FROM debian:bullseye

RUN apt-get update && apt-get install -y --no-install-recommends && \
    apt-get install -y vsftpd

COPY conf/vsftpd.conf /etc/vsftpd/vsftpd.conf
COPY tools/script.sh /tmp/script.sh

ENTRYPOINT ["sh", "/tmp/script.sh"]