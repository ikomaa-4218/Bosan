#!/bin/bash

echo "🚀 Setting up Java Web Login Application..."
WORKSPACE_DIR="$(pwd)"

# Install Tomcat
echo "📦 Installing Apache Tomcat..."
TOMCAT_VERSION="9.0.97"
TOMCAT_TGZ="apache-tomcat-${TOMCAT_VERSION}.tar.gz"
TOMCAT_URL="https://archive.apache.org/dist/tomcat/tomcat-9/v${TOMCAT_VERSION}/bin/${TOMCAT_TGZ}"

if [ ! -d /opt/tomcat ]; then
  cd /tmp
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$TOMCAT_URL" -o "$TOMCAT_TGZ"
  else
    wget -q "$TOMCAT_URL" -O "$TOMCAT_TGZ"
  fi

  tar -xzf "$TOMCAT_TGZ"
  sudo rm -rf /opt/tomcat
  sudo mv "apache-tomcat-${TOMCAT_VERSION}" /opt/tomcat
  sudo chmod +x /opt/tomcat/bin/*.sh
else
  echo "✅ Tomcat already installed at /opt/tomcat"
fi

# Create symbolic link for easier access
sudo ln -sf /opt/tomcat/bin/catalina.sh /usr/local/bin/tomcat

echo "✅ Tomcat installed successfully!"

# Navigate back to workspace
cd "$WORKSPACE_DIR" || true

echo "📝 Setup complete! Run 'bash run.sh' to start the application."
