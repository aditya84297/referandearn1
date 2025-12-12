version: '3.8'

services:
  web:
    build: .
    ports:
      - "8080:8080"
    environment:
      - BOT_TOKEN=${BOT_TOKEN}
      - PORT=8080
    volumes:
      - ./users.json:/var/www/html/users.json
      - ./error.log:/var/www/html/error.log
      - ./.htaccess:/var/www/html/.htaccess
      - ./apache-config.conf:/etc/apache2/sites-available/000-default.conf
    restart: unless-stopped