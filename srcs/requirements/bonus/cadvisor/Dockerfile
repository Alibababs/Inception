FROM debian:bookworm

ARG CADVISOR_VERSION=v0.47.2

RUN apt-get update && \
    apt-get install -y --no-install-recommends curl ca-certificates && \
    rm -rf /var/lib/apt/lists/* && \
    useradd -r -s /bin/false cadvisor && \
    curl -L "https://github.com/google/cadvisor/releases/download/${CADVISOR_VERSION}/cadvisor-${CADVISOR_VERSION}-linux-amd64" \
    -o /usr/bin/cadvisor && \
    chmod +x /usr/bin/cadvisor
    
USER cadvisor

EXPOSE 8080

ENTRYPOINT ["/usr/bin/cadvisor"]
CMD ["--logtostderr"]