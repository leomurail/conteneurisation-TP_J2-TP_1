# TP 1 : Déploiement d'un microservice avec Docker

## Prérequis

- Docker
- make

## Architecture du projet 

```bash
.
├── app.py : microservice flask
├── Dockerfile : instructions pour construire l'image docker
├── install.sh : script d'installation
├── instructions.pdf : instructions du TP
├── Makefile : makefile pour automatiser les tâches
├── README.md : ce fichier
└── requirements.txt : dépendances python
```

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

## QCM

Pour la dernière question j'ai sans faire exprès submit le form sans le vouloir.

Je voulais dire, quand on essaie de supprimer une image avec un conteneur déjà build ca me cela :

```bash
Error response from daemon: conflict: unable to delete microservice:latest (must be forced) - container 19cc6fa79058 is using its referenced image a36f6aa1de53
```