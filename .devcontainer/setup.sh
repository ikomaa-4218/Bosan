#!/bin/bash

echo "🚀 Setting up Java Web Login Application..."

# Install Tomcat
echo "📦 Installing Apache Tomcat..."
cd /tmp
wget -q https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.97/bin/apache-tomcat-9.0.97.tar.gz
tar -xzf apache-tomcat-9.0.97.tar.gz
sudo mv apache-tomcat-9.0.97 /opt/tomcat
sudo chmod +x /opt/tomcat/bin/*.sh

# Create symbolic link for easier access
sudo ln -s /opt/tomcat/bin/catalina.sh /usr/local/bin/tomcat

echo "✅ Tomcat installed successfully!"

# Navigate back to workspace
cd /workspaces/$(basename $PWD) || cd /workspace

echo "📝 Setup complete! Run 'bash run.sh' to start the application."
