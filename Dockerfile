# Stage 1: Build static binary
FROM arm32v7/alpine:latest AS builder

RUN apk add --no-cache \
    build-base \
    ca-certificates \
    openssl-dev \
    openssl-libs-static \
    curl

WORKDIR /tmp
RUN curl -sSL https://github.com/esnet/iperf/archive/refs/tags/3.18.tar.gz | tar -xzf - && \
    cd iperf-3.18 && \
    ./configure --prefix=/usr --enable-static-bin --disable-shared CFLAGS="-Wno-error=incompatible-pointer-types -Wno-error" && \
    make -j$(nproc) && \
    make install

# Stage 2: Empty container (Zero OS bloat)
FROM scratch

COPY --from=builder /usr/bin/iperf3 /iperf3

ENTRYPOINT ["/iperf3"]
