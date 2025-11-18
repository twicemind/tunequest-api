# Node.js LTS Version
FROM node:20-alpine

# Arbeitsverzeichnis erstellen
WORKDIR /app

# Package.json und package-lock.json kopieren
COPY src/package*.json ./

# Dependencies installieren
RUN npm ci --only=production

# Source-Code kopieren (vollständige Struktur)
COPY src/ .

# data-Verzeichnis erstellen (wird vom Volume überschrieben)
RUN mkdir -p /app/data

# Port exposieren
EXPOSE 3000

# Umgebungsvariablen
ENV NODE_ENV=production
ENV PORT=3000
ENV API_KEY=tunequest-dev-key-2024

# Server starten
CMD ["node", "server.js"]
