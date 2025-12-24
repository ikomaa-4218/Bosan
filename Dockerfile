# Use Tomcat base image
FROM tomcat:9.0-jdk17

# Set working directory
WORKDIR /app

# Copy source files
COPY src /app/src
COPY webapp /app/webapp

# Create classes directory
RUN mkdir -p /app/webapp/WEB-INF/classes

# Compile servlets
RUN javac -cp "/usr/local/tomcat/lib/servlet-api.jar" \
    -d /app/webapp/WEB-INF/classes \
    /app/src/com/login/LoginServlet.java \
    /app/src/com/login/LogoutServlet.java

# Deploy to Tomcat
RUN cp -r /app/webapp/* /usr/local/tomcat/webapps/ROOT/

# Expose port
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
