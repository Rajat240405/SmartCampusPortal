<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.portal.model.Complaint, java.util.List" %>
<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
    String successParam = request.getParameter("success");
%>
                <!DOCTYPE html>
                <html>

                <head>
                    <meta charset="UTF-8">
                    <title>View Complaints - Smart Campus Portal</title>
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
                            max-width: 1000px;
                            margin: 40px auto;
                            padding: 0 20px;
                        }

                        .page-header {
                            display: flex;
                            justify-content: space-between;
                            align-items: center;
                            margin-bottom: 20px;
                        }

                        .page-header h2 {
                            margin: 0;
                            color: #333;
                        }

                        .btn {
                            background-color: #1a73e8;
                            color: white;
                            padding: 8px 18px;
                            text-decoration: none;
                            border-radius: 4px;
                            font-size: 14px;
                        }

                        .btn:hover {
                            background-color: #1558b0;
                        }

                        .success-msg {
                            background-color: #e8f5e9;
                            color: #2e7d32;
                            padding: 12px;
                            border-radius: 4px;
                            margin-bottom: 18px;
                            font-size: 14px;
                        }

                        .error-msg {
                            background-color: #fdecea;
                            color: #c62828;
                            padding: 12px;
                            border-radius: 4px;
                            margin-bottom: 18px;
                            font-size: 14px;
                        }

                        /* ---- Complaints Table ---- */
                        table {
                            width: 100%;
                            border-collapse: collapse;
                            background-color: #ffffff;
                            border-radius: 8px;
                            overflow: hidden;
                            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                        }

                        th {
                            background-color: #1a73e8;
                            color: white;
                            padding: 12px 15px;
                            text-align: left;
                            font-size: 14px;
                        }

                        td {
                            padding: 11px 15px;
                            border-bottom: 1px solid #e0e0e0;
                            font-size: 14px;
                            color: #444;
                        }

                        tr:last-child td {
                            border-bottom: none;
                        }

                        tr:nth-child(even) {
                            background-color: #f9f9f9;
                        }

                        tr:hover {
                            background-color: #e8f0fe;
                        }

                        /* ---- Status Badge ---- */
                        .badge {
                            padding: 4px 10px;
                            border-radius: 12px;
                            font-size: 12px;
                            font-weight: bold;
                        }

                        .badge-pending {
                            background-color: #fff3e0;
                            color: #e65100;
                        }

                        .badge-resolved {
                            background-color: #e8f5e9;
                            color: #2e7d32;
                        }

                        .badge-rejected {
                            background-color: #fdecea;
                            color: #c62828;
                        }

                        .no-data {
                            text-align: center;
                            padding: 40px;
                            color: #999;
                            font-size: 15px;
                            background-color: #ffffff;
                            border-radius: 8px;
                            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                        }
                    </style>
                </head>

                <body>

                    <div class="navbar">
                        <h1>&#127979; Smart Campus Portal</h1>
                        <div class="links">
                            <a href="dashboard.jsp">Dashboard</a>
                            <a href="complaint.jsp">Submit Complaint</a>
                            <a href="LogoutServlet">Logout</a>
                        </div>
                    </div>

                    <div class="container">
                        <div class="page-header">
                            <h2>&#128203; All Complaints</h2>
                            <a href="complaint.jsp" class="btn">+ New Complaint</a>
                        </div>

                        <!-- Success message after complaint submission -->
                        <% if ("true".equals(successParam)) { %>
                            <div class="success-msg">&#10003; Complaint submitted successfully! Status is set to
                                <strong>Pending</strong>.</div>
                            <% } %>

                                <!-- Error message -->
                                <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
                                    <div class="error-msg">
                                        <%= error %>
                                    </div>
                                    <% } %>

                                        <!-- Complaints Table -->
                                        <% if (complaints !=null && !complaints.isEmpty()) { %>
                                            <table>
                                                <thead>
                                                    <tr>
                                                        <th>#</th>
                                                        <th>Student Name</th>
                                                        <th>Department</th>
                                                        <th>Issue Type</th>
                                                        <th>Description</th>
                                                        <th>Status</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% for (Complaint c : complaints) { %>
                                                        <tr>
                                                            <td>
                                                                <%= c.getId() %>
                                                            </td>
                                                            <td>
                                                                <%= c.getStudentName() %>
                                                            </td>
                                                            <td>
                                                                <%= c.getDepartment() %>
                                                            </td>
                                                            <td>
                                                                <%= c.getIssueType() %>
                                                            </td>
                                                            <td>
                                                                <%= c.getDescription() %>
                                                            </td>
                                                            <td>
                                                                <%
                                                                    String status = c.getStatus();
                                                                    String badgeClass = "badge-pending";
                                                                    if ("Resolved".equalsIgnoreCase(status)) {
                                                                        badgeClass = "badge-resolved";
                                                                    }
                                                                    if ("Rejected".equalsIgnoreCase(status)) {
                                                                        badgeClass = "badge-rejected";
                                                                    }
                                                                %>
                                                                    <span class="badge <%= badgeClass %>">
                                                                        <%= status %>
                                                                    </span>
                                                            </td>
                                                        </tr>
                                                        <% } %>
                                                </tbody>
                                            </table>
                                            <% } else { %>
                                                <div class="no-data">
                                                    &#128230; No complaints found. <a href="complaint.jsp">Submit one
                                                        now!</a>
                                                </div>
                                                <% } %>
                    </div>
                </body>

                </html>