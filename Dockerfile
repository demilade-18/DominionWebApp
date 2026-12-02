# Use Tomcat as the base image
FROM tomcat:10.1-jdk17

# Remove default apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your web folder into Tomcat's webapps
COPY web/ /usr/local/tomcat/webapps/ROOT/

# Copy your compiled classes and libs
# (You will need to build the project first in IntelliJ to generate the 'out' folder)
COPY out/production/DominionWebApp/ /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/
COPY web/WEB-INF/lib/ /usr/local/tomcat/webapps/ROOT/WEB-INF/lib/

EXPOSE 8080