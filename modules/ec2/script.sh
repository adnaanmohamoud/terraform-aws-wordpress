#!/bin/bash

apt update -y
apt install -y apache2 php php-mysql wget unzip
systemctl enable apache2
systemctl start apache2

cd /tmp
wget https://wordpress.org/latest.zip
unzip latest.zip
cp -r wordpress/* /var/www/html/
chown -R www-data:www-data /var/www/html

echo "Good job Adnaan!!!!!!!!"