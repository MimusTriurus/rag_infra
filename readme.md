#### Cборка и запуск контейнера с volume:
* `docker build --no-cache -t etl_confluence_scrapper:latest .; docker run  --mount type=bind,source=/mnt/c/Users/a_zvyagintsev/RAG_share,target=/app/output Etl_confluence_scrapper:latest`

### Minio [actual]
* Install: `kubectl apply -f minio-deployment.yaml`
* Run UI: `minikube service minio-service --url`
* Delete: `kubectl delete -f minio-deployment.yaml`

