<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Submit Complaint - Smart Campus Portal</title>
            <style>
                body {
                    font-family: Arial, sans-serif;
                    background-color: #f0f2f5;
                    margin: 0;
                    padding: 0;
                }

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

                .navbar .links a {
                    color: white;
                    text-decoration: none;
                    margin-left: 20px;
                    font-size: 14px;
                }

                .navbar .links a:hover {
                    text-decoration: underline;
                }

                .container {
                    max-width: 600px;
                    margin: 40px auto;
                    padding: 0 20px;
                }

                .form-box {
                    background-color: #ffffff;
                    padding: 35px;
                    border-radius: 8px;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                }

                .form-box h2 {
                    margin-top: 0;
                    color: #333;
                    margin-bottom: 20px;
                }

                label {
                    display: block;
                    margin-bottom: 5px;
                    font-weight: bold;
                    color: #555;
                }

                input[type="text"],
                select,
                textarea {
                    width: 100%;
                    padding: 10px;
                    margin-bottom: 18px;
                    border: 1px solid #ccc;
                    border-radius: 4px;
                    box-sizing: border-box;
                    font-size: 14px;
                    font-family: Arial, sans-serif;
                }

                textarea {
                    resize: vertical;
                    height: 100px;
                }

                input[type="submit"] {
                    background-color: #1a73e8;
                    color: white;
                    padding: 10px 25px;
                    border: none;
                    border-radius: 4px;
                    font-size: 15px;
                    cursor: pointer;
                }

                input[type="submit"]:hover {
                    background-color: #1558b0;
                }

                .back-link {
                    display: inline-block;
                    margin-bottom: 20px;
                    color: #1a73e8;
                    text-decoration: none;
                    font-size: 14px;
                }

                .back-link:hover {
                    text-decoration: underline;
                }

                .error-msg {
                    background-color: #fdecea;
                    color: #c62828;
                    padding: 10px;
                    border-radius: 4px;
                    margin-bottom: 15px;
                    font-size: 13px;
                }
            </style>
        </head>

        <body>

            <div class="navbar">
                <h1>&#127979; Smart Campus Portal</h1>
                <div class="links">
                    <a href="dashboard.jsp">Dashboard</a>
                    <a href="ComplaintServlet?action=view">View Complaints</a>
                    <a href="LogoutServlet">Logout</a>
                </div>
            </div>

            <div class="container">
                <a href="dashboard.jsp" class="back-link">&#8592; Back to Dashboard</a>

                <div class="form-box">
                    <h2>&#128221; Submit a Campus Complaint</h2>

                    <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
                        <div class="error-msg">
                            <%= error %>
                        </div>
                        <% } %>

                            <form action="ComplaintServlet" method="post">

                                <label for="student_name">Student Name</label>
                                <input type="text" id="student_name" name="student_name"
                                    placeholder="Enter your full name" required />

                                <label for="department">Department</label>
                                <input type="text" id="department" name="department" placeholder="e.g. Computer Science"
                                    required />

                                <label for="issue_type">Issue Type</label>
                                <select id="issue_type" name="issue_type" required>
                                    <option value="" disabled selected>-- Select Issue Type --</option>
                                    <option value="WiFi">WiFi Problem</option>
                                    <option value="Classroom">Classroom Problem</option>
                                    <option value="Hostel">Hostel Problem</option>
                                    <option value="Library">Library Problem</option>
                                    <option value="Canteen">Canteen Problem</option>
                                    <option value="Other">Other</option>
                                </select>

                                <label for="description">Description</label>
                                <textarea id="description" name="description"
                                    placeholder="Describe the issue in detail..." required></textarea>

                                <input type="submit" value="Submit Complaint" />
                            </form>
                </div>
            </div>
        </body>

        </html>