FROM debian:bullseye

RUN apt update -y && apt upgrade -y && \
    apt install -y mariadb-server

COPY conf/50-server.cnf	/etc/mysql/mariadb.conf.d/50-server.cnf

COPY tools/scriptSQL.sh /scriptSQL.sh
RUN chmod +x /scriptSQL.sh
ENTRYPOINT ["/scriptSQL.sh"]