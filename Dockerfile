FROM node:18-slim

# Installation Chrome (de la doc officielle)
RUN apt-get update \
    && apt-get install -y wget gnupg \
    && wget -q -O - https://dl-ssl.google.com/linux/linux_signing_key.pub | apt-key add - \
    && sh -c 'echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google.list' \
    && apt-get update \
    && apt-get install -y google-chrome-stable \
    && rm -rf /var/lib/apt/lists/*

# Installation du serveur MCP
RUN npm install -g @modelcontextprotocol/server-puppeteer

WORKDIR /app

# Lancer le serveur MCP en mode stdio
CMD ["npx", "@modelcontextprotocol/server-puppeteer", "--launch-options", "{\"headless\":true,\"executablePath\":\"/usr/bin/google-chrome-stable\",\"args\":[\"--no-sandbox\",\"--disable-setuid-sandbox\",\"--disable-dev-shm-usage\",\"--disable-gpu\",\"--no-first-run\",\"--disable-extensions\"]}"]