echo "Criando as imagens................"

docker build -t mateusAlves/projeto-backend:1.0 backend/.
docker build -t mateusAlves/projeto-database:1.0 database/.

echo "Realizando o push das imagens para o Docker Hub..."

docker push mateusAlves/projeto-backend:1.0
docker push mateusAlves/projeto-database:1.0

echo "Criando serviços no cluster Kubernetes..."
kubectl apply -f ./services.yml

echo "Criando os deployments no cluster Kubernetes..."
kubectl apply -f ./deployment.yml
