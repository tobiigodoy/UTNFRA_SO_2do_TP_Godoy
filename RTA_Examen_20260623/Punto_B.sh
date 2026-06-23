sudo nano /usr/local/bin/GodoyAltaUser-Groups.sh
sudo chmod +x /usr/local/bin/GodoyAltaUser-Groups.sh
sudo /usr/local/bin/GodoyAltaUser-Groups.sh vagrant ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
cat /etc/passwd | grep 2P_
cat /etc/group | grep -E "2P_GDesa|2P_GTest|2PSupervisores"
