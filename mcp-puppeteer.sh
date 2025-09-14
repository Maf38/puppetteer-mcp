#!/bin/bash

# Script wrapper pour le serveur MCP Puppeteer Docker
# Ce script lance le conteneur Docker et gère la communication stdio

docker run --rm -i \
  --name puppeteer-mcp-instance \
  puppetteer-mcp_puppeteer-mcp