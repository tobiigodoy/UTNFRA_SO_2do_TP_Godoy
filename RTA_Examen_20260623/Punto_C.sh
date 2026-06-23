sudo systemctl status docker
sudo apt-get update

sudo apt-get install ca-certificates curl

sudo install -m 0755 -d /etc/apt/keyrings

sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc

sudo chmod a+r /etc/apt/keyrings/docker.asc
echo 

"deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu 

(. /etc/os-release && echo "
VERSION_CODENAME") stable" | 

sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update

sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo docker run hello-world

sudo systemctl status docker
cd ~/UTN-FRA_SO_Examenes/202406/docker/

cat index.html

nano index.html
cat > Dockerfile << 'EOF'

FROM nginx

COPY index.html /usr/share/nginx/html/index.html

EOF

cat Dockerfile
sudo docker build -t web1-godoy .
sudo docker run -d --name web1-godoy -p 8080:80 web1-godoy

sudo docker ps

curl http://localhost:8080
sudo docker login
sudo docker tag web1-godoy tobiuu/web1-godoy

sudo docker push tobiuu/web1-godoy
cat > run.sh << 'EOF'

#!/bin/bash

docker run -d --name web1-godoy -p 8080:80 tobiuu/web1-godoy

EOF

chmod +x run.sh

cat run.sh

ls -l run.sh
