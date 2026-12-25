FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl gzip jq libopus0 ffmpeg tar \
    && rm -rf /var/lib/apt/lists/*

ARG BUILD_ARCH
ARG TARGETARCH
RUN arch_key="${BUILD_ARCH:-${TARGETARCH:-$(uname -m)}}" \
    && case "${arch_key}" in \
      aarch64|arm64) server_asset="vipi-server-linux-arm64.gz" ;; \
      amd64|x86_64) server_asset="vipi-server-linux-amd64.gz" ;; \
      *) echo "Unsupported arch: ${arch_key}" >&2; exit 1 ;; \
    esac \
    && mkdir -p /opt/vipi/web \
    && curl -fsSL "https://github.com/longhd2/ViPi_Offline/releases/download/server-rust-3.1.2/${server_asset}" -o /tmp/vipi-server.gz \
    && gunzip -c /tmp/vipi-server.gz > /opt/vipi/vipi-server \
    && rm -f /tmp/vipi-server.gz \
    && chmod +x /opt/vipi/vipi-server \
    && curl -fsSL "https://github.com/longhd2/ViPi_Offline/releases/download/server-rust-3.1.2/vipi-web.tar.gz" -o /tmp/vipi-web.tar.gz \
    && tar -xzf /tmp/vipi-web.tar.gz -C /opt/vipi/ \
    && rm -f /tmp/vipi-web.tar.gz

COPY run.sh /run.sh
RUN sed -i 's/\r$//' /run.sh && chmod +x /run.sh

CMD ["/run.sh"]
