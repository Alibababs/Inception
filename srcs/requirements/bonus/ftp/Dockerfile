FROM debian:bullseye

RUN apt-get update && apt-get install -y --no-install-recommends vsftpd && \
    rm -rf /var/lib/apt/lists/*

COPY conf/vsftpd.conf /etc/vsftpd/vsftpd.conf
COPY tools/script.sh /script.sh

EXPOSE 21

ENTRYPOINT ["sh", "/script.sh"]