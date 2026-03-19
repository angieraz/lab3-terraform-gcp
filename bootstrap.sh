#!/bin/bash
# Надійний скрипт ініціалізації з прямими шляхами (без $ для Terraform)

# 1. Оновлення та встановлення
apt-get update
apt-get install -y apache2

# 2. Налаштування глобального порту Apache
sed -i "s/Listen 80/Listen ${web_port}/" /etc/apache2/ports.conf

# 3. Створення папки сайту
mkdir -p ${doc_root}

# 4. Запис HTML з Terraform
cat <<EOF > ${doc_root}/index.html
${html_content}
EOF

# 5. Створення конфігурації VirtualHost
# Використовуємо прямі шляхи до логів, щоб уникнути конфліктів з Terraform
cat <<EOF > /etc/apache2/sites-available/site_17.conf
<VirtualHost *:${web_port}>
    ServerName ${server_name}
    DocumentRoot ${doc_root}
    <Directory ${doc_root}>
        AllowOverride None
        Require all granted
    </Directory>
    ErrorLog /var/log/apache2/error.log
    CustomLog /var/log/apache2/access.log combined
</VirtualHost>
EOF

# 6. Права доступу
chown -R www-data:www-data ${doc_root}
chmod -R 755 ${doc_root}

# 7. Активація конфігурації
a2dissite 000-default
a2ensite site_17.conf

# 8. Відкриваємо порти на рівні ОС
ufw allow ${web_port}/tcp || true

# 9. Перезапуск сервісу
systemctl restart apache2