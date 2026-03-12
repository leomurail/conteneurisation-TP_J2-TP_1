# TP 1 : Déploiement d'un microservice avec Docker

Ce projet contient un microservice Python très simple réalisé avec le framework Flask, et son Dockerfile associé pour permettre de le conteneuriser.
L'objectif est de s'initier à la création d'image Docker et au déploiement de conteneur.

## Fichiers du projet

- `app.py` : Le code source principal du microservice (Flask). Il expose une route `/` retournant un JSON.
- `requirements.txt` : La liste des dépendances Python (ici, uniquement Flask).
- `Dockerfile` : Les instructions permettant de construire l'image Docker contenant l'environnement Python 3.9 et le code source de l'application.

## Instructions pour tester

### 1. Construire l'image Docker

Placez-vous à la racine du projet (là où se trouve le `Dockerfile`) et exécutez la commande suivante :

```bash
docker build -t microservice .
```

### 2. Démarrer le conteneur

Une fois l'image construite, vous pouvez lancer un conteneur basé sur cette image. Le port `5000` du conteneur est mappé sur le port `5000` de votre machine hôte :

```bash
docker run -d -p 5000:5000 microservice
```

*(L'option `-d` permet de lancer le conteneur en arrière-plan (mode détaché).*

### 3. Tester l'API

Une fois le conteneur démarré, vous pouvez tester l'API à l'aide de `curl` ou de votre navigateur web :

```bash
curl http://localhost:5000
```

Vous devriez recevoir la réponse JSON suivante :

```json
{"message": "Hello from Dockerized Microservice!"}
```

> **Note (Utilisateurs macOS) :** Si vous recevez une erreur `403 Forbidden` ou que le port est bloqué, cela est souvent dû au service "AirPlay Receiver" d'Apple qui utilise le port `5000`. Dans ce cas, vous pouvez lancer le conteneur en mappant un autre port de votre machine, par exemple `5001` :
> ```bash
> docker run -d -p 5001:5000 microservice
> ```
> Et tester avec `curl http://localhost:5001`.# conteneurisation-TP_J2-TP_1
