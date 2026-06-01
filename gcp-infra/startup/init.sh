#!/bin/bash
set -e

apt-get update -y
apt-get install -y nginx


METADATA_URL="http://metadata.google.internal/computeMetadata/v1/instance/attributes"
HEADER="Metadata-Flavor: Google"

curl -sf -H "$HEADER" "$METADATA_URL/app-content" \
  > /var/www/html/index.html

curl -sf -H "$HEADER" "$METADATA_URL/nginx-conf" \
  > /etc/nginx/sites-available/default


chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

nginx -t

systemctl restart nginx
systemctl enable nginx

echo "startup.sh completed successfully" >> /var/log/startup-script.log
