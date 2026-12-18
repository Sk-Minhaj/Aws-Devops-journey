# Day 21 - Kubernetes with Minikube

## What I did
- Installed Minikube and kubectl (winget)
- Started a local single-node cluster with the Docker driver
- Deployed a pod from my Docker Hub image and exposed it with a NodePort service
- Opened it in the browser with minikube service

## Commands
```
minikube start --driver=docker
kubectl get nodes
kubectl get pods -n kube-system
kubectl run my-nginx --image=irfanfine/my-nginx-site:1.0
kubectl get pods
kubectl expose pod my-nginx --type=NodePort --port=80
kubectl get svc
minikube service my-nginx
minikube stop
```
## Result
The page "Hello from Docker!" opened through the service tunnel.