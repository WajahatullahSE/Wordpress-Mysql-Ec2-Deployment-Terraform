#!/bin/bash
# Update packages
yum update -y

# Install Apache, PHP, and required extensions
amazon-linux-extras install -y php8.2
yum install -y httpd wget unzip

# Start and enable Apache
systemctl start httpd
systemctl enable httpd

# Download and set up WordPress
cd /tmp
wget https://wordpress.org/latest.zip
unzip latest.zip
cp -r wordpress/* /var/www/html/
chown -R apache:apache /var/www/html/
chmod -R 755 /var/www/html/

# Configure WordPress connection details (from Terraform variables)
cd /var/www/html
cp wp-config-sample.php wp-config.php

# Substitute database connection values dynamically
sed -i "s/database_name_here/${db_name}/" wp-config.php
sed -i "s/username_here/${db_user}/" wp-config.php
sed -i "s/password_here/${db_password}/" wp-config.php
sed -i "s/localhost/${db_host}/" wp-config.php

# Restart Apache to apply changes
systemctl restart httpd
