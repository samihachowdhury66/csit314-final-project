# CSIT314 Final Project

Author: Samiha Chowdhury

## Project Overview

This project demonstrates the deployment of a Spring Boot
HelloWorld application connected to a MySQL database
using Kubernetes and Minikube.

## Technologies Used

- Java 17
- Spring Boot
- Maven
- Docker
- Kubernetes
- Minikube
- Jenkins
- Nexus Repository Manager
- MySQL
- GitHub

## Requirements

- Docker Desktop
- Minikube
- kubectl
- Java 17
- Git

## Deployment Instructions

Start Docker Desktop and run:

    chmod +x deploy.sh
    ./deploy.sh

## Verify Kubernetes Resources

    kubectl get pods
    kubectl get deployments
    kubectl get services
    kubectl get configmaps
    kubectl get pv,pvc

## Access the Web Application

    minikube service webapp-service --url

## Access Jenkins

    kubectl port-forward deployment/jenkins 8083:8080

## Access Nexus

    kubectl port-forward deployment/nexus 8085:8081

## Jenkins Pipeline

The Jenkinsfile is designed to retrieve source code
from GitHub, build a JAR file, and upload it to Nexus.

Create a Maven hosted repository named helloworld-releases
and configure Jenkins credentials with the ID
nexus-credentials before running the pipeline.

## Current Limitations

Intermittent Minikube connection timeouts have prevented
complete verification of the deployment and pipeline.

The database credentials are for demonstration only.

## Kubernetes Deployment and Verification

### Question 1 - Jenkins
kubectl apply -f jenkins-deployment.yaml
kubectl get pods -l app=jenkins

### Question 2 - Nexus
kubectl apply -f nexus-deployment.yaml
kubectl get pods -l app=nexus

### Question 3 - MySQL
kubectl apply -f mysql-deployment.yaml
kubectl get pods -l app=mysql

### Question 4 - ConfigMap
kubectl apply -f mysql-configmap.yaml
kubectl get configmap mysql-config

### Question 5 - Jenkins Pipeline
The Jenkinsfile defines checkout, Maven build,
and Nexus artifact upload stages.
Full pipeline execution was not verified.

### Question 6 - Web Application
kubectl apply -f webapp-deployment.yaml
kubectl get pods -l app=webapp

### Question 7 - Persistent Volume
kubectl apply -f mysql-pv.yaml
kubectl get pv

### Question 8 - Persistent Volume Claim
kubectl apply -f mysql-pvc.yaml
kubectl get pvc

### Question 9 - Services
kubectl apply -f mysql-service.yaml
kubectl apply -f webapp-service.yaml
kubectl get services
kubectl port-forward svc/webapp-service 8086:8080

Application: http://localhost:8086
Database: http://localhost:8086/database

### Question 10 - Automated Deployment
chmod +x deploy.sh
./deploy.sh

Apply the ConfigMap, PV, and PVC before starting
MySQL. Build and load the application image before
deploying the webapp. The deploy.sh script handles
the deployment sequence.

