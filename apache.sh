#!/bin/bash
dnf update -y
dnf install -y httpd
PRIVATE_IP=$(hostname -I | awk '{print $1}')
cat > /var/www/html/index.html <<HTML
<h1>Welcome to My Web Server</h1>
<p>Served by Apache on Private IP: ${PRIVATE_IP}</p>
HTML
systemctl start httpd
systemctl enable httpd
