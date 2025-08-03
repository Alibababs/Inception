FROM debian:bullseye

RUN apt update -y && apt upgrade -y && \
    apt install -y vsftpd

COPY conf/vsftpd.conf /etc/vsftpd/vsftpd.conf
COPY tools/script.sh /tmp/script.sh

ENTRYPOINT ["sh", "/tmp/script.sh"]