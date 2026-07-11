#!/bin/sh

# 1. Membaca kredensial dari file Docker Secrets
USER_LOGIN=$(cat /run/secrets/username.txt)
PASS_LOGIN=$(cat /run/secrets/password.txt)

# 2. Membuat file auth-config.js dengan nama variabel yang tepat
cat <<EOF > /usr/share/nginx/html/auth-config.js
const AUTH_USER = "${USER_LOGIN}";
const AUTH_PASS = "${PASS_LOGIN}";
const AUTH_PASSWORD = "${PASS_LOGIN}";
EOF

# 3. Menjalankan perintah utama (start nginx)
exec "$@"
