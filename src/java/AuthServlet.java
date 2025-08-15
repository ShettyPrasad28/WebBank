/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.*;
import java.sql.*;
import DataBase.*;
import java.util.*;
import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.WebServlet;

/**
 *
 * @author prasa
 */
@WebServlet(urlPatterns = {"/AuthServlet"})
public class AuthServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("mail");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        HttpSession session = request.getSession();
        switch (role) {
            case "admin":
                final String adminEmail = "admin@gmail.com";
                final String adminpass = "admin123";
                if (adminEmail.equals(email) && adminpass.equals(password)) {

                    session.setAttribute("email", email);
                    session.setAttribute("role",role);
                    response.sendRedirect("adminDashboard.jsp");
                } else {
                    request.setAttribute("errorMessage", "Invalid Admin Credentials");
                    RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
                    rd.forward(request, response);
                }
                break;
            case "manager":
                String qury = "SELECT * FROM manager WHERE manager_email=?";
                try ( Connection conn = dbConnection.getConnection();  PreparedStatement ps = conn.prepareStatement(qury)) {
                    ps.setString(1, email);
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        String pass = rs.getNString("password");
                        if (pass.equals(password)) {
                            session.setAttribute("email", email);
                            session.setAttribute("role",role);
                            response.sendRedirect("managerDashboard.jsp");
                        } else {
                            request.setAttribute("errorMessage", "Invalid password");
                            request.getRequestDispatcher("login.jsp").forward(request, response);
                            return;
                        }
                    } else {
                        request.setAttribute("errorMessage", "Manager account not found");
                        request.getRequestDispatcher("login.jsp").forward(request, response);
                        return;
                    }

                } catch (SQLException ex) {
                    request.setAttribute("errorMessage", "Database error");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                    return;

                }
                break;
            case "customer":
                String cqury = "SELECT * FROM customer WHERE Email=?";
                try ( Connection conn = dbConnection.getConnection();  PreparedStatement ps = conn.prepareStatement(cqury)) {
                    ps.setString(1, email);
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        String pass = rs.getNString("password");
                        if (pass.equals(password)) {
                            session.setAttribute("email", email);
                            session.setAttribute("role",role);
                            response.sendRedirect("customerDashboard.jsp");
                        } else {
                            request.setAttribute("errorMessage", "Invalid password");
                            request.getRequestDispatcher("login.jsp").forward(request, response);
                        }
                    } else {
                        request.setAttribute("errorMessage", "Customer account not found");
                        request.getRequestDispatcher("login.jsp").forward(request, response);
                    }

                } catch (SQLException ex) {
                    request.setAttribute("errorMessage", "Database error");
                    request.getRequestDispatcher("login.jsp").forward(request, response);

                }
                break;
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
}
