FROM debian:bullseye

# Mise à jour des packages et installation des dépendances
RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Création d'un utilisateur non-root pour la sécurité
RUN useradd -r -s /bin/false cadvisor

# Téléchargement de cAdvisor
ARG CADVISOR_VERSION=v0.47.2
RUN curl -L "https://github.com/google/cadvisor/releases/download/${CADVISOR_VERSION}/cadvisor-${CADVISOR_VERSION}-linux-amd64" \
    -o /usr/bin/cadvisor && \
    chmod +x /usr/bin/cadvisor

# Exposition du port par défaut de cAdvisor
EXPOSE 8080

# Changement vers l'utilisateur non-root
USER cadvisor

# Point d'entrée
ENTRYPOINT ["/usr/bin/cadvisor"]

# Arguments par défaut
CMD ["--logtostderr"]