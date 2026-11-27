#!/bin/bash
echo "Criando grupos"

sudo groupadd GRP_ADM
sudo groupadd GRP_VEN
sudo groupadd GRP_SEC


echo "Criando diretorios"

sudo mkdir /home/publico
sudo chmod 777 /home/publico
sudo mkdir /home/adm
sudo mkdir /home/ven
sudo mkdir /home/sec

echo "Crinado usuarios e jogando em seus grupos"

sudo useradd carlos     -c "Carlos" -m -s /bin/bash  -p $(openssl passwd -6 1234)      -G GRP_ADM
sudo passwd guest$i -e
sudo useradd maria      -c "Maria" -m -s /bin/bash  -p $(openssl passwd -6 1234)       -G GRP_ADM
sudo useradd joao       -c "João" -m -s /bin/bash  -p $(openssl passwd -6 1234)        -G GRP_ADM

sudo useradd debora     -c "Débora" -m -s /bin/bash  -p $(openssl passwd -6 1234)      -G GRP_VEN
sudo useradd sebastiana -c "Sebastiana" -m -s /bin/bash  -p $(openssl passwd -6 1234)  -G GRP_VEN
sudo useradd roberto    -c "Roberto" -m -s /bin/bash  -p $(openssl passwd -6 1234)     -G GRP_VEN


sudo useradd josefina   -c "Josefina" -m -s /bin/bash  -p $(openssl passwd -6 1234)    -G GRP_SEC
sudo useradd amanda     -c "Amanda" -m -s /bin/bash  -p $(openssl passwd -6 1234)      -G GRP_SEC
sudo useradd rogerio    -c "Rogerio" -m -s /bin/bash  -p $(openssl passwd -6 1234)     -G GRP_SEC

echo "Definindo cada grupo proprietário de seu diretorio"

sudo chown root:GRP_ADM /home/adm
sudo chown root:GRP_VEN /home/ven
sudo chown root:GRP_SEC /home/sec


echo "Definindo permissões"

sudo chmod 770 /home/adm
sudo chmod 770 /home/sec
sudo chmod 770 /home/ven


