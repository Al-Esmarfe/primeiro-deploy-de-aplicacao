echo "Criando as imagens................"

docker build -t Al-Esmarfe/projeto-backend:1.0 backend/.
docker build -t Al-Esmarfe/projeto-database:1.0 database/.

echo "Realizando o push das imagens para o Docker Hub..."

docker push Al-Esmarfe/projeto-backend:1.0
docker push Al-Esmarfe/projeto-database:1.0

echo "Criando serviços no cluster Kubernetes..."
kubectl apply -f ./services.yml

echo "Criando os deployments no cluster Kubernetes..."
kubectl apply -f ./deployment.yml
