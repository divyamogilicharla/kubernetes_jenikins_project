# Use CentOS base image
FROM centos:7

# Maintainer details
MAINTAINER shikhar.devops@gmail.com

# Install required packages
RUN yum install -y httpd \
    zip \
    unzip

# Download free CSS template zip directly into web root
ADD https://www.free-css.com/assets/files/free-css-templates/download/page254/photogenic.zip /var/www/html/

# Set working directory
WORKDIR /var/www/html/

# Unzip the template
RUN unzip photogenic.zip

# Copy website files to web root
RUN cp -rvf photogenic/* .

# Remove unwanted files
RUN rm -rf photogenic photogenic.zip

# Run Apache in foreground
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]

# Expose Apache port
EXPOSE 80 443
