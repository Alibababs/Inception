FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y --no-install-recommends mariadb-server && \
    rm -rf /var/lib/apt/lists/*

COPY conf/50-server.cnf	/etc/mysql/mariadb.conf.d/50-server.cnf
COPY tools/scriptSQL.sh /scriptSQL.sh

EXPOSE 3306

ENTRYPOINT ["sh", "/scriptSQL.sh"]
