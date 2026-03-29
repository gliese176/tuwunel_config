upstream tuwunel {
  server tuwunel:29030; # IP and port where tuwunel is listening
}

# Client-Server API over HTTPS (port 443)
server {
  listen 443 ssl;
  listen [::]:443 ssl;
  http2 on;
  server_name matrix.example.ru;

  # Nginx standard body size is 1MB, which is quite small for media uploads
  # Increase this to match the max_request_size in your tuwunel.toml
  client_max_body_size 100M;

  # Forward requests to Tuwunel
  location / {
    proxy_pass http://tuwunel;

    # Preserve host and scheme - critical for proper Matrix operation
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-For $remote_addr;
    proxy_set_header X-Forwarded-Proto https;
  }

  # TLS configuration (Let's Encrypt example using certbot)
  # ssl_certificate /etc/letsencrypt/live/matrix.gliese176.ru/fullchain.pem;
  # ssl_certificate_key /etc/letsencrypt/live/matrix.gliese176.ru/privkey.pem;
  ssl_certificate /certs/matrix.example.ru/fullchain.pem;
  ssl_certificate_key /certs/matrix.example.ru/privkey.pem;
}

# Matrix Federation over HTTPS (port 8448)
# Only needed if you want to federate with other homeservers
# Don't forget to open port 8448 in your firewall!
server {
  listen 8448 ssl;
  listen [::]:8448 ssl;
  http2 on;
  server_name matrix.example.com;

  # Same body size increase for larger files
  client_max_body_size 100M;

  # Forward to the same local port as client-server API
  location / {
    proxy_pass http://tuwunel;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-For $remote_addr;
    proxy_set_header X-Forwarded-Proto https;
  }

  # TLS configuration (same certificates as above)
  # ssl_certificate /etc/letsencrypt/live/matrix.gliese176.ru/fullchain.pem;
  # ssl_certificate_key /etc/letsencrypt/live/matrix.gliese176.ru/privkey.pem;
  ssl_certificate /certs/matrix.example.ru/fullchain.pem;
  ssl_certificate_key /certs/matrix.example.ru/privkey.pem;
}