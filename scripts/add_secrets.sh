#!/bin/bash

kubectl delete secret infra-creds

kubectl create secret generic infra-creds \
--from-literal=confluence_token=42 \
--from-literal=accesskey=minio_admin \
--from-literal=secretkey=minio_admin

echo "==============="
echo "CONFLUENCE TOKEN: $(kubectl get secret infra-creds -o jsonpath='{.data.confluence_token}' | base64 --decode)"
echo "MINIO LOGIN: $(kubectl get secret infra-creds -o jsonpath='{.data.accesskey}' | base64 --decode)"
echo "MINIO PASSWORD: $(kubectl get secret infra-creds -o jsonpath='{.data.secretkey}' | base64 --decode)"