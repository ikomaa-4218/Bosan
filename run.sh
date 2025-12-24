#!/bin/bash

echo "🔨 Compiling Java servlets..."

# Create classes directory
mkdir -p webapp/WEB-INF/classes

# Tomcat 10 instance in the workspace (Jakarta Servlet API)
TOMCAT_BASE="/workspaces/Bosan/.tomcat"
SERVLET_API_JAR="/usr/share/java/jakarta-servlet-api-6.1.0.jar"

# Create a user-owned Tomcat instance if missing
if [ ! -d "$TOMCAT_BASE" ]; then
    tomcat10-instance-create "$TOMCAT_BASE"
fi

# Compile servlets
javac -cp "$SERVLET_API_JAR" \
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
rm -rf "$TOMCAT_BASE/webapps/login-app"

# Copy webapp to Tomcat
cp -r webapp "$TOMCAT_BASE/webapps/login-app"

echo "🚀 Starting Tomcat server..."

# Stop Tomcat if running
"$TOMCAT_BASE/bin/shutdown.sh" 2>/dev/null

# Start Tomcat
"$TOMCAT_BASE/bin/startup.sh"

echo ""
echo "✨ Application is starting..."
echo "🌐 Access your app at: http://localhost:8080/login-app/"
echo ""
echo "📝 Demo credentials:"
echo "   Username: admin"
echo "   Password: password"
echo ""
echo "To stop the server, run: $TOMCAT_BASE/bin/shutdown.sh"
echo "To view logs, run: tail -f $TOMCAT_BASE/logs/catalina.out"
