<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");
%>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Dashboard - Smart Campus Portal</title>
            <style>
                body {
                    font-family: Arial, sans-serif;
                    background-color: #f0f2f5;
                    margin: 0;
                    padding: 0;
                }

                /* ---- Top Navigation Bar ---- */
                .navbar {
                    background-color: #1a73e8;
                    color: white;
                    padding: 15px 30px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .navbar h1 {
                    margin: 0;
                    font-size: 20px;
                }

                .navbar a {
                    color: white;
                    text-decoration: none;
                    font-size: 14px;
                    background-color: #c62828;
                    padding: 7px 14px;
                    border-radius: 4px;
                }

                .navbar a:hover {
                    background-color: #b71c1c;
                }

                /* ---- Main Content ---- */
                .container {
                    padding: 40px;
                    max-width: 900px;
                    margin: 0 auto;
                }

                .welcome-box {
                    background-color: #ffffff;
                    padding: 25px 30px;
                    border-radius: 8px;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                    margin-bottom: 30px;
                }

                .welcome-box h2 {
                    margin: 0 0 5px;
                    color: #333;
                }

                .welcome-box p {
                    margin: 0;
                    color: #777;
                    font-size: 14px;
                }

                /* ---- Dashboard Cards ---- */
                .card-grid {
                    display: flex;
                    gap: 20px;
                    flex-wrap: wrap;
                }

                .card {
                    background-color: #ffffff;
                    border-radius: 8px;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                    padding: 30px;
                    text-align: center;
                    flex: 1;
                    min-width: 200px;
                    text-decoration: none;
                    color: #333;
                    transition: transform 0.2s;
                }

                .card:hover {
                    transform: translateY(-3px);
                    box-shadow: 0 4px 14px rgba(0, 0, 0, 0.15);
                }

                .card .icon {
                    font-size: 40px;
                    margin-bottom: 15px;
                }

                .card h3 {
                    margin: 0 0 8px;
                    font-size: 18px;
                }

                .card p {
                    margin: 0;
                    color: #777;
                    font-size: 13px;
                }

                .card.blue {
                    border-top: 4px solid #1a73e8;
                }

                .card.green {
                    border-top: 4px solid #2e7d32;
                }
            </style>
        </head>

        <body>

            <!-- Navigation Bar -->
            <div class="navbar">
                <h1>&#127979; Smart Campus Service Portal</h1>
                <a href="LogoutServlet">Logout</a>
            </div>

            <div class="container">

                <!-- Welcome Banner -->
                <div class="welcome-box">
                    <h2>Welcome, <%= username %>!</h2>
                    <p>Role: <strong>
                            <%= role %>
                        </strong> &nbsp;|&nbsp; Use the options below to manage campus complaints.</p>
                </div>

                <!-- Dashboard Cards -->
                <div class="card-grid">
                    <a href="complaint.jsp" class="card blue">
                        <div class="icon">&#128221;</div>
                        <h3>Submit Complaint</h3>
                        <p>Report a WiFi, classroom, or hostel issue.</p>
                    </a>
                    <a href="ComplaintServlet?action=view" class="card green">
                        <div class="icon">&#128203;</div>
                        <h3>View Complaints</h3>
                        <p>See all submitted complaints and their status.</p>
                    </a>
                </div>

            </div>
        </body>

        </html>