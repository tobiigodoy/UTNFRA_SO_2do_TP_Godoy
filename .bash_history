exit
sudo fdisk -l
sudo fdisk /dev/sdc
sudo fdisk /dev/sdd
sudo fdisk -l /dev/sdc
sudo fdisk -l /dev/sdd
sudo wipefs -a /dev/sdc1
sudo wipefs -a /dev/sdd1
sudo pvcreate /dev/sdc1
sudo pvcreate /dev/sdd1
sudo vgcreate vg_datos /dev/sdc1
sudo vgcreate vg_temp /dev/sdd1
sudo lvcreate -L 5M vg_datos -n lv_docker
sudo lvcreate -L 1.5G vg_datos -n lv_workareas
sudo lvcreate -L 512M vg_temp -n lv_swap
sudo pvs
sudo vgs
sudo lvs
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_docker
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_workareas
sudo mkdir -p /var/lib/docker
sudo mkdir -p /work
sudo mount /dev/mapper/vg_datos-lv_docker /var/lib/docker
sudo mount /dev/mapper/vg_datos-lv_workareas /work
df -h
sudo mkswap /dev/mapper/vg_temp-lv_swap
sudo swapon /dev/mapper/vg_temp-lv_swap
free -h
swapon -s
sudo su
cat /etc/fstab
mkdir -p ~/RTA_Examen_$(date +%Y%m%d)
ls ~/
nano ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
nano ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
git --version
git clone https://github.com/upszot/UTN-FRA_SO_Examenes.git
./UTN-FRA_SO_Examenes/202406/script_Precondicion.sh
source ~/.bashrc
history -a
cat ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
sudo nano /usr/local/bin/GodoyAltaUser-Groups.sh
sudo chmod +x /usr/local/bin/GodoyAltaUser-Groups.sh
sudo /usr/local/bin/GodoyAltaUser-Groups.sh vagrant ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
cat /etc/passwd | grep 2P_
cat /etc/group | grep -E "2P_GDesa|2P_GTest|2PSupervisores"
sudo grep "^vagrant:" /etc/shadow
sudo grep "^2P_202406_Prog1:" /etc/shadow
nano ~/RTA_Examen_$(date +%Y%m%d)/Punto_B.sh
sudo cp /usr/local/bin/GodoyAltaUser-Groups.sh ~/RTA_Examen_$(date +%Y%m%d)/
sudo systemctl status docker
sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo   "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" |   sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo docker run hello-world
sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo docker run hello-world
sudo systemctl status docker
ls ~/UTN-FRA_SO_Examenes/202406/docker/
cat ~/UTN-FRA_SO_Examenes/202406/docker/index.html
nano ~/UTN-FRA_SO_Examenes/202406/docker/index.html
vagrant@ubuntu-jammy:~$ nano ~/UTN-FRA_SO_Examenes/202406/docker/index.html
nano ~/UTN-FRA_SO_Examenes/202406/docker/index.html
cat ~/UTN-FRA_SO_Examenes/202406/docker/index.html
cat ~/UTN-FRA_SO_Examenes/202406/docker/Dockerfile
cat > ~/UTN-FRA_SO_Examenes/202406/docker/Dockerfile << 'EOF'
FROM nginx
COPY index.html /usr/share/nginx/html/index.html
EOF

cat ~/UTN-FRA_SO_Examenes/202406/docker/Dockerfile
cd ~/UTN-FRA_SO_Examenes/202406/docker/
docker build -t web1-Godoy .
sudo docker build -t web1-Godoy .
o
sudo docker build -t web1-godoy.
vagrant@ubuntu-jammy:~/UTN-FRA_SO_Examenes/202406/docker$ o
o: command not found:~$ cat ~/UTN-FRA_SO_Examenes/202406/docker/Dockerfile
vagrant@ubuntu-jammy:~/UTN-FRA_SO_Examenes/202406/docker$ sudo docker build -t web1-godoy.
ERROR: docker: 'docker buildx build' requires 1 argument
vagrant@ubuntu-jammy:~$ cd ~/UTN-FRA_SO_Examenes/202406/docker/
Usage:  docker buildx build [OPTIONS] PATH | URL | -cker$ docker build -t web1-Godoy .
ERROR: permission denied while trying to connect to the docker API at unix:///var/run/docker.sock
Run 'docker buildx build --help' for more informationker$ sudo docker build -t web1-Godoy .
vagrant@ubuntu-jammy:~/UTN-FRA_SO_Examenes/202406/docker$
clear
pwd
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
history
nano ~/RTA_Examen_$(date +%Y%m%d)/Punto_C.sh
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_C.sh
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ls -la
cat playbook.yml
cat ansible.cfg
ls -la inventory/
cat inventory/hosts 2>/dev/null
find roles/ -type f
cat roles/2do_parcial/tasks/main.yml
cat roles/2do_parcial/vars/main.yml
ls roles/2do_parcial/templates/ 2>/dev/null
nproc
ip addr show | grep "inet "
cat /etc/os-release | grep -i ^name
mkdir -p roles/2do_parcial/templates
cat > roles/2do_parcial/templates/datos_alumno.txt.j2 << 'EOF'
Nombre: Tobias Apellido: Godoy
Division: 115
EOF

cat > roles/2do_parcial/templates/datos_equipo.txt.j2 << 'EOF'
IP: {{ ansible_default_ipv4.address }}
Distribucion: {{ ansible_facts.distribution }}
Cantidad de Cores: {{ ansible_facts.processor_vcpus | default(ansible_facts.processor_count) }}
EOF

ls roles/2do_parcial/templates/
cat roles/2do_parcial/templates/datos_alumno.txt.j2
cat roles/2do_parcial/templates/datos_equipo.txt.j2
nano roles/2do_parcial/tasks/main.yml
cat roles/2do_parcial/tasks/main.yml
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ansible-playbook -i inventory/hosts playbook.yml -l localhost
sudo apt install wget gpg
UBUNTU_CODENAME=jammy
wget -O- "https://keyserver.ubuntu.com/pks/lookup?fingerprint=on&op=get&search=0x6125E2A8C77F2818FB7BD15B93C4A3FD7BB9C367" | sudo gpg --dearmour -o /usr/share/keyrings/ansible-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/ansible-archive-keyring.gpg] http://ppa.launchpad.net/ansible/ansible/ubuntu $UBUNTU_CODENAME main" | sudo tee /etc/apt/sources.list.d/ansible.list
sudo apt update && sudo apt install ansible
ansible --version
ansible-playbook -i inventory/hosts playbook.yml -l localhost
cat /tmp/2do_parcial/alumno/datos_alumno.txt
cat /tmp/2do_parcial/equipo/datos_equipo.txt
cat /etc/sudoers.d/2PSupervisores
sudo cat /etc/sudoers.d/2PSupervisores
nano ~/RTA_Examen_$(date +%Y%m%d)/Punto_D.sh
ls ~/RTA_Examen_$(date +%Y%m%d)/
cd ~
git clone https://github.com/tobiigodoy/UTNFRA_SO_2do_TP_Godoy.git
cd UTNFRA_SO_2do_TP_Godoy
cp -r ~/UTN-FRA_SO_Examenes/202406 .
cp -r ~/RTA_Examen_$(date +%Y%m%d) .
history -a
cp ~/.bash_history .
ls -la
git add .
git commit -m "Entrega 2do TP - Godoy"
git config --global user.email "tobiasgodoyy7@gmail.com"
git config --global user.name "Tobias Godoy"
git add .
git commit -m "Entrega 2do TP - Godoy"
git log -1
git push origin main
git push origin main
git push origin main
nano ~/RTA_Examen_$(date +%Y%m%d)/Punto_E.sh
cd ~/UTNFRA_SO_2do_TP_Godoy
cp ~/RTA_Examen_$(date +%Y%m%d)/Punto_E.sh RTA_Examen_$(date +%Y%m%d)/
git add .
git commit -m "Agrego Punto_E.sh"
git push origin main
sudo adduser godoy
sudo usermod -aG sudo godoy
su - godoy
history -a
grep -i "adduser\|usermod" ~/.bash_history
cd ~/UTNFRA_SO_2do_TP_Godoy
cp ~/.bash_history .
git add .
git commit -m "Actualizo historial con creacion de usuario personal"
git push origin main
cat ~/.bash_history_clean > ~/.bash_history
grep -n "github_pat_" ~/.bash_history
rm ~/.bash_history_clean
cp ~/.bash_history .
git add .bash_history
git commit --amend -m "Actualizo historial con creacion de usuario personal"
git push origin main
grep -n "adduser\|usermod" ~/.bash_history
cp -r ~/UTN-FRA_SO_Examenes/202406/. ./202406/
cp -r ~/RTA_Examen_$(date +%Y%m%d)/. ./RTA_Examen_$(date +%Y%m%d)/
