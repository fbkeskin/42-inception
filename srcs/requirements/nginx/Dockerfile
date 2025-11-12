FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y \
    nginx \
    curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY ./conf/nginx.conf /etc/nginx/conf.d/default.conf

RUN mkdir -p /etc/nginx/ssl

COPY ./conf/ssl/fatkeski.42.fr.crt /etc/nginx/ssl/
COPY ./conf/ssl/fatkeski.42.fr.key /etc/nginx/ssl/


RUN mkdir -p /var/www/html
RUN curl -o /tmp/wordpress.tar.gz https://wordpress.org/latest.tar.gz && \
    tar -xvf /tmp/wordpress.tar.gz -C /var/www/html --strip-components=1 && \
    rm /tmp/wordpress.tar.gz

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]

