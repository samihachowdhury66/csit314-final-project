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
