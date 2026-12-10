# Day 18 - Push Docker Image to Docker Hub

Docker Hub repo: https://hub.docker.com/r/irfanfine/my-nginx-site

## Commands used
docker tag my-nginx-site:1.0 irfanfine/my-nginx-site:1.0
docker push irfanfine/my-nginx-site:1.0
docker rmi irfanfine/my-nginx-site:1.0 my-nginx-site:1.0
docker pull irfanfine/my-nginx-site:1.0
docker run -d --name nginxtest -p 8083:80 irfanfine/my-nginx-site:1.0

## Result
Image pushed to Docker Hub, pulled again after deleting the local copy,
and the site opened on http://localhost:8083