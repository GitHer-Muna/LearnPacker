#!/bin/bash

set -euxo pipefail

: "${WEBSITE_TITLE:?WEBSITE_TITLE is required}"
: "${WEBSITE_MESSAGE:?WEBSITE_MESSAGE is required}"

echo "Configuring custom Nginx website..."

sudo mkdir -p /var/www/html

sudo tee /var/www/html/index.html > /dev/null <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${WEBSITE_TITLE}</title>
</head>
<body>
    <h1>${WEBSITE_TITLE}</h1>
    <p>${WEBSITE_MESSAGE}</p>
    <hr>
    <p>Provisioned using HashiCorp Packer.</p>
</body>
</html>
EOF

sudo chown -R www-data:www-data /var/www/html

sudo systemctl enable nginx
sudo systemctl restart nginx

echo "Verifying Nginx website..."

curl --fail http://localhost/

echo "Website configuration completed successfully."
