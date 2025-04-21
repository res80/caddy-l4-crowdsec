# Base image: Alpine (leichtgewichtig)
FROM alpine:latest

# Installiere die notwendigen Abhängigkeiten, um Caddy auszuführen
RUN apk add --no-cache ca-certificates

# Kopiere den Caddy-Binary in das Container-Image
COPY caddy /usr/bin/caddy

# Setze die nötigen Berechtigungen für den Caddy-Binary
RUN chmod +x /usr/bin/caddy

# Kopiere die Caddy-Konfigurationsdatei (optional, falls du eine hast)
# COPY Caddyfile /etc/caddy/Caddyfile

# Standard-Ports freigeben
EXPOSE 80 443

# Startbefehl für Caddy
ENTRYPOINT ["caddy"]
CMD ["run", "--config", "/etc/caddy/Caddyfile"]
