/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import DataBase.*;
import javax.servlet.http.*;
import java.sql.*;

/**
 *
 * @author prasa
 */
@WebServlet(urlPatterns = {"/updateCustomerServlet"})
public class updateCustomerServlet extends HttpServlet {

  @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    HttpSession session = request.getSession(false);
    if (session == null || !"manager".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp");
        return;
    }

    String managerEmail = (String) session.getAttribute("email");
    String customerEmail = request.getParameter("cemail");
    String field = request.getParameter("update_option");
    String new_val = request.getParameter("new_val");

  

    try (Connection conn = dbConnection.getConnection()) {
        // Get manager ID
        String getManagerQuery = "SELECT managerid FROM manager WHERE manager_email = ?";
        PreparedStatement mps = conn.prepareStatement(getManagerQuery);
        mps.setString(1, managerEmail);
        ResultSet mrs = mps.executeQuery();

        if (!mrs.next()) {
            request.setAttribute("errorMessage", "Manager not found.");
            request.getRequestDispatcher("updateCustomer.jsp").forward(request, response);
            return;
        }
        int managerId = mrs.getInt("managerid");

        // Get customer ID
        String getCustomerQuery = "SELECT customer_id FROM customer WHERE Email=? AND manager_id = ?";
        PreparedStatement cps = conn.prepareStatement(getCustomerQuery);
        cps.setString(1, customerEmail);
        cps.setInt(2, managerId);
        ResultSet crs = cps.executeQuery();

        if (!crs.next()) {
            request.setAttribute("errorMessage", "Customer not found or not under your branch.");
            request.getRequestDispatcher("updateCustomer.jsp").forward(request, response);
            return;
        }
        int customerId = crs.getInt("customer_id");

        // PhoneNumber validation
        if ("PhoneNumber".equals(field)) {
            try {
                long phone = Long.parseLong(new_val);
                String phoneCheck = "SELECT customer_id FROM customer WHERE PhoneNumber = ? AND customer_id != ?";
                PreparedStatement ps = conn.prepareStatement(phoneCheck);
                ps.setLong(1, phone);
                ps.setInt(2, customerId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    request.setAttribute("errorMessage", "Phone number already in use.");
                    request.getRequestDispatcher("updateCustomer.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Invalid phone number format.");
                request.getRequestDispatcher("edit_customer.jsp").forward(request, response);
                return;
            }
        }

        // Email validation
        if ("Email".equalsIgnoreCase(field)) {
            String emailCheck = "SELECT customer_id FROM customer WHERE Email = ? AND customer_id != ?";
            PreparedStatement eps = conn.prepareStatement(emailCheck);
            eps.setString(1, new_val);
            eps.setInt(2, customerId);
            ResultSet ers = eps.executeQuery();
            if (ers.next()) {
                request.setAttribute("errorMessage", "Email already in use.");
                request.getRequestDispatcher("updateCustomer.jsp").forward(request, response);
                return;
            }
        }

        // Update
        String updateQuery = "UPDATE customer SET " + field + " = ? WHERE customer_id = ?";
        PreparedStatement ups = conn.prepareStatement(updateQuery);
        if ("PhoneNumber".equals(field)) {
            ups.setLong(1, Long.parseLong(new_val));
        } else {
            ups.setString(1, new_val);
        }
        ups.setInt(2, customerId);
        int rows = ups.executeUpdate();

        if (rows > 0) {
            request.setAttribute("success", "Details updated sucessfully");
            request.getRequestDispatcher("managerDashboard.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Update failed.");
            request.getRequestDispatcher("updateCustomer.jsp").forward(request, response);
        }

    } catch (SQLException e) {
        e.printStackTrace();
        request.setAttribute("errorMessage", "Database error: " + e.getMessage());
        request.getRequestDispatcher("updateCustomer.jsp").forward(request, response);
    }
}


    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
