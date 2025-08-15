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
@WebServlet(urlPatterns = {"/newCustomerServlet"})
public class newCustomerServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"manager".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.jsp");
            return;
        }
        String cust_name = request.getParameter("cname");
        String cust_mobile = request.getParameter("mobile");
        long phone = Long.parseLong(cust_mobile);
        String cust_email = request.getParameter("cemail");
        String cust_pass = request.getParameter("pass");

        try ( Connection conn = dbConnection.getConnection()) {
            //to get manager id from username logged in
            String mid = "SELECT managerid FROM manager WHERE manager_email=?";
            PreparedStatement mps = conn.prepareStatement(mid);
            mps.setString(1, (String) session.getAttribute("email"));
            ResultSet mrs = mps.executeQuery();
            mrs.next();
            int managerid = mrs.getInt("managerid");

            //check phone number
            String query_phone = "SELECT customer_id FROM customer WHERE PhoneNumber=?";
            PreparedStatement cphone = conn.prepareStatement(query_phone);
            cphone.setLong(1, phone);
            ResultSet prs = cphone.executeQuery();
            if (prs.next()) {
                request.setAttribute("errorMessage", "Mobile Number is already registered");
                request.getRequestDispatcher("createCustomer.jsp").forward(request, response);
                return;
            } else {
                //auto generate customer id
                String maxIdQuery = "SELECT MAX(customer_id) AS max_id FROM customer";
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(maxIdQuery);

                int nextCustomerId = 1; // default if no records
                if (rs.next() && rs.getInt("max_id") > 0) {
                    nextCustomerId = rs.getInt("max_id") + 1;
                }

                String insertquery = "INSERT INTO customer(customer_id,customer_name,Email,PhoneNumber,manager_id,password)VALUES(?,?,?,?,?,?)";
                PreparedStatement insert = conn.prepareStatement(insertquery);
                insert.setInt(1, nextCustomerId);
                insert.setString(2, cust_name);
                insert.setString(3, cust_email);
                insert.setLong(4, phone);
                insert.setInt(5, managerid);
                insert.setString(6, cust_pass);
                insert.executeUpdate();
                response.sendRedirect("createAccount.jsp?customer_id=" + nextCustomerId);

            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Failed");
            request.getRequestDispatcher("createCustomer.jsp").forward(request, response);
            return;
        }
    }

    
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
