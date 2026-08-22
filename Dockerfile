FROM arm32v7/alpine:latest

# Install build dependencies
RUN apk add --no-cache \
    build-base \
    ca-certificates \
    openssl-dev \
    curl

# Download, compile with GCC 14 workaround, and install iperf 3.18
WORKDIR /tmp
RUN curl -sSL https://github.com/esnet/iperf/archive/refs/tags/3.18.tar.gz | tar -xzf - && \
    cd iperf-3.18 && \
    ./configure --prefix=/usr CFLAGS="-Wno-error=incompatible-pointer-types -Wno-error" && \
    make -j$(nproc) && \
    make install && \
    cd / && \
    rm -rf /tmp/iperf-3.18

# Clean up build dependencies
RUN apk del build-base curl

ENTRYPOINT ["iperf3"]
