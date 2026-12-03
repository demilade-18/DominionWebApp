# Use a Tomcat image compatible with your Jakarta Servlet API
FROM tomcat:10.1-jdk17

# Remove the default Tomcat welcome page
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the WAR file built by Maven into Tomcat's webapps folder
COPY target/ROOT.war /usr/local/tomcat/webapps/ROOT.war

# Expose the port Tomcat listens on
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]