package com.portal.servlet;

import com.portal.dao.DBConnection;
import com.portal.model.Complaint;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * ComplaintServlet.java
 * Handles two actions:
 * POST /ComplaintServlet?action=submit – Insert a new complaint
 * GET /ComplaintServlet?action=view – Retrieve and display all complaints
 */
public class ComplaintServlet extends HttpServlet {

    // --------------------------------------------------------
    // POST – Submit a new complaint
    // --------------------------------------------------------
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String studentName = request.getParameter("student_name");
        String department = request.getParameter("department");
        String issueType = request.getParameter("issue_type");
        String description = request.getParameter("description");

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO complaints (student_name, department, issue_type, description, status) "
                    + "VALUES (?, ?, ?, ?, 'Pending')";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, studentName);
            ps.setString(2, department);
            ps.setString(3, issueType);
            ps.setString(4, description);
            ps.executeUpdate();

            // Redirect to view complaints after successful submission
            response.sendRedirect("ComplaintServlet?action=view&success=true");

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to submit complaint: " + e.getMessage());
            request.getRequestDispatcher("complaint.jsp").forward(request, response);
        }
    }

    // --------------------------------------------------------
    // GET – View all complaints
    // --------------------------------------------------------
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("view".equals(action)) {
            List<Complaint> complaints = new ArrayList<>();

            try (Connection con = DBConnection.getConnection()) {

                String role = (String) session.getAttribute("role");
                String sql;

                // Admin sees all; students could be filtered – for simplicity everyone sees all
                sql = "SELECT * FROM complaints ORDER BY id DESC";

                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    Complaint c = new Complaint();
                    c.setId(rs.getInt("id"));
                    c.setStudentName(rs.getString("student_name"));
                    c.setDepartment(rs.getString("department"));
                    c.setIssueType(rs.getString("issue_type"));
                    c.setDescription(rs.getString("description"));
                    c.setStatus(rs.getString("status"));
                    complaints.add(c);
                }

            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("error", "Failed to load complaints: " + e.getMessage());
            }

            request.setAttribute("complaints", complaints);
            request.getRequestDispatcher("viewComplaints.jsp").forward(request, response);
        } else {
            response.sendRedirect("dashboard.jsp");
        }
    }
}
