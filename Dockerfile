FROM tomcat:10.1-jdk17
RUN rm -rf /usr/local/tomcat/webapps/*

# Force deletion of any cached ROOT directory
RUN rm -rf /usr/local/tomcat/webapps/ROOT

COPY --from=build /app/target/ROOT.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
CMD ["catalina.sh", "run"]