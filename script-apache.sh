#!/bin/bash

echo "atualizando o sistema..."

apt-get update
apt-get upgrade -y

echo "instalando apache e pacote site..."

apt-get install apache2 -y
apt-get install unzip -y
cd /tmp
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip
unzip main.zip
cp -r /tmp/linux-site-dio-main/* /var/www/html
