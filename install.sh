#!/bin/bash

IMAGE_NAME="microservice"
PORT_HOST=5005
PORT_CONTAINER=5000

echo "Nettoyage..."
docker stop $IMAGE_NAME-container
docker rm $IMAGE_NAME-container

echo "Construction de l'image Docker..."
docker build -t $IMAGE_NAME .

echo "Lancement sur http://localhost:$PORT_HOST"
docker run -d -p $PORT_HOST:$PORT_CONTAINER $IMAGE_NAME

echo "Terminé !"