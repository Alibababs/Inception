FROM debian:bullseye

RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -r -s /bin/false cadvisor

ARG CADVISOR_VERSION=v0.47.2
RUN curl -L "https://github.com/google/cadvisor/releases/download/${CADVISOR_VERSION}/cadvisor-${CADVISOR_VERSION}-linux-amd64" \
    -o /usr/bin/cadvisor && \
    chmod +x /usr/bin/cadvisor

EXPOSE 8080

USER cadvisor

ENTRYPOINT ["/usr/bin/cadvisor"]

CMD ["--logtostderr"]