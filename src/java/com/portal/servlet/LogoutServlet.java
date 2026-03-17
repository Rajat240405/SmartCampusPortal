package com.portal.servlet;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * LogoutServlet.java
 * Invalidates the current HTTP session and redirects to the login page.
 */
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate(); // Clear all session attributes
        }
        response.sendRedirect("login.jsp");
    }
}
