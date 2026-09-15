FROM httpd:alpine

COPY src/ /usr/local/apache2/htdocs/

# Apache ships with a default block in httpd.conf denying any request for
# dotfiles (".ht*"). Stripping it here on purpose: this is the actual
# misconfiguration the challenge is about — without it, .htaccess becomes
# a normal, fetchable static file instead of a blocked one.
RUN sed -i '/<Files "\.ht\*">/,/<\/Files>/d' /usr/local/apache2/conf/httpd.conf

EXPOSE 80
