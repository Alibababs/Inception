FROM debian:bullseye

RUN apt-get update && \
    apt-get install -y --no-install-recommends mariadb-server

COPY conf/50-server.cnf	/etc/mysql/mariadb.conf.d/50-server.cnf

COPY tools/scriptSQL.sh /scriptSQL.sh
RUN chmod +x /scriptSQL.sh
ENTRYPOINT ["/scriptSQL.sh"]