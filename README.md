# TP 1 : Déploiement d'un microservice avec Docker

## Fichiers du projet

- `app.py` : Le code source principal du microservice (Flask). Il expose une route `/` retournant un JSON.
- `requirements.txt` : La liste des dépendances Python (ici, uniquement Flask).
- `Dockerfile` : Les instructions permettant de construire l'image Docker contenant l'environnement Python 3.9 et le code source de l'application.

## Instructions pour tester

### 1. Getting started

```bash
make install
```

### 3. Tester l'API

```bash
make test
```

Messag attendu :

```json
{"message": "Hello from Dockerized Microservice!"}
```