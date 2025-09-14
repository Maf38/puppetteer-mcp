# Serveur MCP Puppeteer

Ce projet fournit un serveur MCP (Model Context Protocol) basé sur Puppeteer, containerisé avec Docker.

## Prérequis

- Docker
- Docker Compose

## Installation et utilisation

### Option 1 : Utiliser l'image Docker officielle (recommandée)

1. **Configuration MCP Client**

Pour utiliser ce serveur MCP dans votre client MCP, ajoutez cette configuration :

```json
{
  "mcpServers": {
    "puppeteer": {
      "command": "docker",
      "args": [
        "run",
        "-i",
        "--rm",
        "--init",
        "-e", "DOCKER_CONTAINER=true",
        "mcp/puppeteer"
      ]
    }
  }
}
```

*L'image officielle `mcp/puppeteer` contient déjà Chromium et toutes les dépendances nécessaires.*

### Option 2 : Utiliser l'image custom (alternative)

1. **Construire l'image Docker :**
   ```bash
   docker-compose build
   ```

2. **Rendre le script exécutable :**
   ```bash
   chmod +x mcp-puppeteer.sh
   ```

3. **Configuration MCP Client**

```json
{
  "mcpServers": {
    "puppeteer": {
      "command": "/path/to/puppeteer-mcp/mcp-puppeteer.sh"
    }
  }
}
```

*Remplacez `/path/to/puppeteer-mcp/` par le chemin absolu vers votre dossier puppeteer-mcp.*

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