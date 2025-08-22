#!/bin/bash

kubectl delete -f jobs/confluence-scrapper-job.yaml
kubectl apply -f jobs/confluence-scrapper-job.yaml

kubectl get pods