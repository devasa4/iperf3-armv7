FROM arm32v7/alpine:3.18

RUN apk add --no-cache iperf3

ENTRYPOINT ["iperf3"]