git clone https://github.com/tobiigodoy/UTNFRA_SO_2do_TP_Godoy.git

cd UTNFRA_SO_2do_TP_Godoy
cp -r ~/UTN-FRA_SO_Examenes/202406 .

cp -r ~/RTA_Examen_$(date +%Y%m%d) .
history -a

cp ~/.bash_history .
git config --global user.email "tobiasgodoyy7@gmail.com"

git config --global user.name "Tobias Godoy"
git add .

git commit -m "Entrega 2do TP - Godoy"

git push origin main
