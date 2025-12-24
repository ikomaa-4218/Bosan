<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <% // Check if user is logged in String username=(String) session.getAttribute("username"); if (username==null) {
        response.sendRedirect("login.html"); return; } // Get session info long
        sessionCreationTime=session.getCreationTime(); long sessionLastAccessTime=session.getLastAccessedTime(); int
        sessionMaxInactive=session.getMaxInactiveInterval(); java.text.SimpleDateFormat sdf=new
        java.text.SimpleDateFormat("MMM dd, yyyy HH:mm:ss"); String loginTime=sdf.format(new
        java.util.Date(sessionCreationTime)); String lastAccess=sdf.format(new java.util.Date(sessionLastAccessTime));
        %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <meta name="description" content="Welcome dashboard">
            <title>Welcome - Dashboard</title>
            <link rel="stylesheet" href="css/style.css">
        </head>

        <body>
            <div class="welcome-container">
                <div class="welcome-card">
                    <div class="welcome-header">
                        <div class="user-avatar">👤</div>
                        <div class="welcome-message">
                            <h2>Welcome, <%= username %>!</h2>
                            <p class="subtitle">You have successfully logged in</p>
                        </div>
                    </div>

                    <div class="welcome-content">
                        <div class="user-info">
                            <div class="info-item">
                                <span class="info-label">Username</span>
                                <span class="info-value">
                                    <%= username %>
                                </span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Login Time</span>
                                <span class="info-value">
                                    <%= loginTime %>
                                </span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Last Activity</span>
                                <span class="info-value">
                                    <%= lastAccess %>
                                </span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Session Timeout</span>
                                <span class="info-value">
                                    <%= sessionMaxInactive / 60 %> minutes
                                </span>
                            </div>
                        </div>

                        <form action="logout" method="GET">
                            <button type="submit" class="btn btn-secondary">Sign Out</button>
                        </form>
                    </div>
                </div>
            </div>

            <script>
                // Add entrance animation
                document.addEventListener('DOMContentLoaded', function () {
                    const card = document.querySelector('.welcome-card');
                    card.style.opacity = '0';
                    card.style.transform = 'translateY(30px)';

                    setTimeout(() => {
                        card.style.transition = 'all 0.6s cubic-bezier(0.16, 1, 0.3, 1)';
                        card.style.opacity = '1';
                        card.style.transform = 'translateY(0)';
                    }, 100);
                });

                // Session timeout warning (5 minutes before expiry)
                const sessionTimeout = <%= sessionMaxInactive %> * 1000;
                const warningTime = sessionTimeout - (5 * 60 * 1000);

                if (warningTime > 0) {
                    setTimeout(() => {
                        alert('Your session will expire in 5 minutes. Please save your work.');
                    }, warningTime);
                }
            </script>
        </body>

        </html>