#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "Starting Minikube..."
minikube start --driver=docker

echo "Checking Kubernetes..."
kubectl get nodes --request-timeout=30s

echo "Deploying ConfigMap..."
kubectl apply -f mysql-configmap.yaml

echo "Deploying persistent storage..."
kubectl apply -f mysql-pv.yaml
kubectl apply -f mysql-pvc.yaml

echo "Deploying MySQL..."
kubectl apply -f mysql-deployment.yaml
kubectl apply -f mysql-service.yaml

echo "Deploying Jenkins..."
kubectl apply -f jenkins-deployment.yaml

echo "Deploying Nexus..."
kubectl apply -f nexus-deployment.yaml

echo "Creating Jenkins and Nexus services..."
kubectl get service jenkins || kubectl expose deployment jenkins --type=NodePort --port=8080
kubectl get service nexus || kubectl expose deployment nexus --type=NodePort --port=8081

echo "Building Spring Boot application..."
chmod +x mvnw
./mvnw clean package -DskipTests

echo "Building Docker image..."
docker build -t helloworld:1.0 .
minikube image load helloworld:1.0

echo "Deploying web application..."
kubectl apply -f webapp-deployment.yaml
kubectl apply -f webapp-service.yaml

echo "Checking resources..."
kubectl get configmaps
kubectl get deployments
kubectl get services
kubectl get pv,pvc
kubectl get pods
