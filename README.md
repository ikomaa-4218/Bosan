# Java Web Login Application

A modern, secure login application built with Java Servlets, JSP, and premium web design.

## 🎨 Features

- **Modern UI Design**: Glassmorphism effects, smooth animations, and vibrant gradients
- **Secure Authentication**: Session-based login with servlet backend
- **Responsive Layout**: Works seamlessly on desktop and mobile devices
- **Session Management**: Automatic timeout and logout functionality
- **Error Handling**: User-friendly error messages and validation

## 📁 Project Structure

```
Bosan/
├── src/
│   └── com/
│       └── login/
│           ├── LoginServlet.java      # Handles user authentication
│           └── LogoutServlet.java     # Handles logout and session cleanup
├── webapp/
│   ├── WEB-INF/
│   │   └── web.xml                    # Servlet configuration
│   ├── css/
│   │   └── style.css                  # Modern styling with animations
│   ├── login.html                     # Login page
│   └── welcome.jsp                    # Welcome dashboard
```

## 🚀 Getting Started

### Prerequisites

- **Java Development Kit (JDK)**: Version 8 or higher
- **Servlet Container**: Apache Tomcat 9.0+ (or any Java EE compatible server)
- **Build Tool** (Optional): Maven or Gradle for easier dependency management

> [!TIP]
> **Don't want to install anything locally?** Check out [CLOUD_SETUP.md](CLOUD_SETUP.md) for running this app in GitHub Codespaces, Docker, or other cloud platforms with zero local installation!

### Deployment Steps

#### Option 1: Using Apache Tomcat

1. **Download and Install Tomcat**
   - Download from [Apache Tomcat](https://tomcat.apache.org/)
   - Extract to your preferred location

2. **Compile Java Files**
   ```bash
   # Navigate to the project directory
   cd d:\Users\azib.suhaimi\Desktop\Usale\Bosan
   
   # Create classes directory
   mkdir -p webapp\WEB-INF\classes
   
   # Compile servlets (adjust paths as needed)
   javac -cp "C:\path\to\tomcat\lib\servlet-api.jar" -d webapp\WEB-INF\classes src\com\login\*.java
   ```

3. **Deploy to Tomcat**
   - Copy the entire `webapp` folder to Tomcat's `webapps` directory
   - Rename it to your desired context path (e.g., `login-app`)
   - Or create a WAR file:
     ```bash
     cd webapp
     jar -cvf login-app.war *
     # Copy login-app.war to tomcat/webapps/
     ```

4. **Start Tomcat**
   ```bash
   # Windows
   C:\path\to\tomcat\bin\startup.bat
   
   # Linux/Mac
   /path/to/tomcat/bin/startup.sh
   ```

5. **Access the Application**
   - Open browser and navigate to: `http://localhost:8080/login-app/`

#### Option 2: Using Eclipse/IntelliJ IDEA

1. **Import Project**
   - File → Import → Existing Projects into Workspace
   - Select the `Bosan` directory

2. **Configure Server**
   - Add Tomcat server to IDE
   - Right-click project → Run As → Run on Server

3. **Access Application**
   - IDE will automatically open browser to the application

### Demo Credentials

```
Username: admin
Password: password
```

## 🎯 Usage

1. **Login**: Navigate to the login page and enter credentials
2. **Dashboard**: After successful login, view your session information
3. **Logout**: Click "Sign Out" to end your session

## 🔒 Security Features

- Session-based authentication
- Password field masking
- Session timeout (30 minutes)
- Automatic session cleanup on logout
- HTTPS ready (configure in server)

## 🎨 Design Highlights

- **Dark Theme**: Easy on the eyes with vibrant accents
- **Glassmorphism**: Modern frosted glass effect
- **Smooth Animations**: Micro-interactions for better UX
- **Responsive**: Mobile-first design approach
- **Custom Typography**: Inter font for clean, modern look

## 📝 Customization

### Change Credentials

Edit `LoginServlet.java`:
```java
private static final String VALID_USERNAME = "your_username";
private static final String VALID_PASSWORD = "your_password";
```

### Modify Session Timeout

Edit `web.xml`:
```xml
<session-config>
    <session-timeout>30</session-timeout> <!-- minutes -->
</session-config>
```

### Update Styling

Edit `webapp/css/style.css` to customize:
- Colors (CSS variables at the top)
- Animations
- Layout and spacing

## 🔧 Troubleshooting

**Issue**: Servlets not found (404 error)
- **Solution**: Ensure servlets are compiled to `webapp/WEB-INF/classes/com/login/`

**Issue**: CSS not loading
- **Solution**: Check that `css/style.css` path is correct relative to `webapp/`

**Issue**: Session not persisting
- **Solution**: Verify cookies are enabled in browser

## 📦 Production Deployment

For production environments:

1. **Use Database Authentication**: Replace hardcoded credentials with database lookup
2. **Hash Passwords**: Use BCrypt or similar for password hashing
3. **Enable HTTPS**: Configure SSL/TLS in your server
4. **Add CSRF Protection**: Implement tokens for form submissions
5. **Input Validation**: Add server-side validation for all inputs
6. **Logging**: Implement proper logging for security events

## 📄 License

This is a demo application for educational purposes.

## 🤝 Contributing

Feel free to fork and customize this project for your needs!

---

**Built with ❤️ using Java Servlets and modern web design principles**
