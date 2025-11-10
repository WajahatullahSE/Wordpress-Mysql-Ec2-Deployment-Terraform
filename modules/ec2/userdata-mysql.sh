#!/bin/bash
yum update -y
yum install -y mysql-server

# Start and enable MySQL
systemctl start mysqld
systemctl enable mysqld

# Secure installation and create DB + user
mysql -e "CREATE DATABASE wordpress;"
mysql -e "CREATE USER 'wpuser'@'%' IDENTIFIED BY 'wpsecurepass';"
mysql -e "GRANT ALL PRIVILEGES ON wordpress.* TO 'wpuser'@'%';"
mysql -e "FLUSH PRIVILEGES;"

# Allow remote connections
sed -i 's/bind-address/#bind-address/' /etc/my.cnf
systemctl restart mysqld


