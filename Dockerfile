FROM amazonlinux
RUN dnf update -y && \
    dnf install -y httpd php 
RUN mkdir /run/php-fpm

RUN echo "ServerName localhost" >> /etc/httpd/conf/httpd.conf


COPY ./html /var/www/html/

CMD ["/bin/sh", "-c", "/usr/sbin/php-fpm && /usr/sbin/httpd -D FOREGROUND"]

EXPOSE 80