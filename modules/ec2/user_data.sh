#!/bin/bash
set -eux

dnf install -y nginx

systemctl enable nginx
systemctl start nginx

echo "<h1>Nginx installed automatically using Terraform User Data</h1>" > /usr/share/nginx/html/index.html
