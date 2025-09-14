# Serveur MCP Puppeteer

Ce projet fournit un serveur MCP (Model Context Protocol) basé sur Puppeteer, containerisé avec Docker.

## Prérequis

- Docker
- Docker Compose

## Installation et utilisation

1. **Construire l'image Docker :**
   ```bash
   docker-compose build
   ```

2. **Configuration MCP Client**

Pour utiliser ce serveur MCP dans votre client MCP, ajoutez cette configuration :

```json
{
  "mcpServers": {
    "puppeteer": {
      "command": "docker",
      "args": [
        "run", "--rm", "-i",
        "--name", "puppeteer-mcp",
        "puppeteer-mcp"
      ]
    }
  }
}
```

## Architecture

- **Dockerfile** : Image basée sur Node.js 18 avec Chrome installé et le serveur MCP Puppeteer configuré pour stdio
- **docker-compose.yml** : Orchestration du container avec variables d'environnement et support stdio

## Fonctionnalités

Le serveur MCP Puppeteer fournit les outils suivants :
- Navigation vers des URLs
- Capture d'écrans
- Clics sur éléments
- Remplissage de formulaires
- Sélection d'éléments
- Survol d'éléments
- Exécution de JavaScript

## Variables d'environnement

- `PUPPETEER_EXECUTABLE_PATH=/usr/bin/google-chrome-stable` : Chemin vers l'exécutable Chrome