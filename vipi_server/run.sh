#!/bin/sh
set -eu

OPTIONS_FILE=/data/options.json
mkdir -p /data/runtime/data

export VIPI_CONFIG_PATH=/data/runtime/config.yaml
export VIPI_DATA_DIR=/data/runtime/data
export VIPI_WEB_DIR=/opt/vipi/web
export VIPI_TIMERS_PATH=/data/runtime/timers.json
export VIPI_LOG_PATH=/data/runtime/server.log

export VIPI_WS_PORT="$(jq -r '.ws_port // 3103' "$OPTIONS_FILE")"
export VIPI_MEDIA_PORT="$(jq -r '.media_port // 8188' "$OPTIONS_FILE")"
export VIPI_API_PORT="$(jq -r '.api_port // 8191' "$OPTIONS_FILE")"
export VIPI_ADMIN_PORT="$(jq -r '.admin_port // 8190' "$OPTIONS_FILE")"

HA_AUTO_CONNECT="$(jq -r '.ha_auto_connect // true' "$OPTIONS_FILE")"

if [ ! -f "$VIPI_CONFIG_PATH" ]; then
    SESSION_SECRET="$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')"
    TTS_PROVIDER="$(jq -r '.tts_provider // "zalo_demo"' "$OPTIONS_FILE")"
    STT_PROVIDER="$(jq -r '.stt_provider // "google"' "$OPTIONS_FILE")"

    {
        printf '%s\n' 'network:'
        printf '%s\n' '  websocket_host: "0.0.0.0"'
        printf '  websocket_port: %s\n' "$VIPI_WS_PORT"
        printf '  media_port: %s\n' "$VIPI_MEDIA_PORT"
        printf '%s\n' '  api_host: "0.0.0.0"'
        printf '  api_port: %s\n' "$VIPI_API_PORT"
        printf '%s\n' 'server:'
        printf '%s\n' '  admin_host: "0.0.0.0"'
        printf '  admin_port: %s\n' "$VIPI_ADMIN_PORT"
        printf '%s\n' 'security:'
        printf '  session_secret: "%s"\n' "$SESSION_SECRET"
        printf '%s\n' 'tts:'
        printf '  provider: "%s"\n' "$TTS_PROVIDER"
        printf '%s\n' 'stt:'
        printf '  provider: "%s"\n' "$STT_PROVIDER"

        if [ "$HA_AUTO_CONNECT" = "true" ] && [ -n "${SUPERVISOR_TOKEN:-}" ]; then
            printf '%s\n' 'home_assistant:'
            printf '%s\n' '  enabled: true'
            printf '%s\n' '  internal_url: "http://supervisor/core"'
            printf '%s\n' '  prefer_internal: true'
            printf '  token: "%s"\n' "$SUPERVISOR_TOKEN"
        fi
    } > "$VIPI_CONFIG_PATH"
    chmod 600 "$VIPI_CONFIG_PATH"
elif [ "$HA_AUTO_CONNECT" = "true" ] && [ -n "${SUPERVISOR_TOKEN:-}" ] && grep -q 'http://supervisor/core' "$VIPI_CONFIG_PATH"; then
    awk -v tok="$SUPERVISOR_TOKEN" '
        /^home_assistant:[[:space:]]*$/ { in_ha=1; print; next }
        in_ha && /^[^[:space:]#]/ { in_ha=0 }
        in_ha && /^[[:space:]]+token:/ {
            match($0, /^[[:space:]]+/)
            print substr($0, 1, RLENGTH) "token: \"" tok "\""
            next
        }
        { print }
    ' "$VIPI_CONFIG_PATH" > "${VIPI_CONFIG_PATH}.tmp"
    mv "${VIPI_CONFIG_PATH}.tmp" "$VIPI_CONFIG_PATH"
    chmod 600 "$VIPI_CONFIG_PATH"
fi

exec /opt/vipi/vipi-server
