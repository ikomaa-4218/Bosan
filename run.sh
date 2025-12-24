#!/bin/bash

echo "🔨 Compiling Java servlets..."

# Create classes directory
mkdir -p webapp/WEB-INF/classes

# Compile servlets
javac -cp "/opt/tomcat/lib/servlet-api.jar" \
      -d webapp/WEB-INF/classes \
      src/com/login/LoginServlet.java \
      src/com/login/LogoutServlet.java

if [ $? -eq 0 ]; then
    echo "✅ Compilation successful!"
else
    echo "❌ Compilation failed!"
    exit 1
fi

echo "📦 Deploying to Tomcat..."

# Clean previous deployment
rm -rf /opt/tomcat/webapps/login-app

# Copy webapp to Tomcat
cp -r webapp /opt/tomcat/webapps/login-app

echo "🚀 Starting Tomcat server..."

# Stop Tomcat if running
/opt/tomcat/bin/catalina.sh stop 2>/dev/null

# Start Tomcat
/opt/tomcat/bin/catalina.sh start

echo ""
echo "✨ Application is starting..."
echo "🌐 Access your app at: http://localhost:8080/login-app/"
echo ""
echo "📝 Demo credentials:"
echo "   Username: admin"
echo "   Password: password"
echo ""
echo "To stop the server, run: /opt/tomcat/bin/catalina.sh stop"
echo "To view logs, run: tail -f /opt/tomcat/logs/catalina.out"
