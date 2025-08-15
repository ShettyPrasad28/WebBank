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
@WebServlet(urlPatterns = {"/newAccountServlet"})
public class newAccountServlet extends HttpServlet {

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"manager".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.jsp");
            return;
        }

        String cust_id = request.getParameter("customer_id");
        int cid=Integer.parseInt(cust_id);
        String acc_type = request.getParameter("account_type");
        String intbal = request.getParameter("init_bal");
        double init_bal = Double.parseDouble(intbal);

        try ( Connection conn = dbConnection.getConnection()) {
            String id = "SELECT MAX(account_id)AS max_id FROM account";
            PreparedStatement ps=conn.prepareStatement(id);
            ResultSet rs=ps.executeQuery();
            int nextacc_id=0;
            if(rs.next()){
                nextacc_id+=rs.getInt("max_id")+1;
            }
            
            String accquery = "INSERT INTO account(account_id,account_type,initial_bal,customer_id)VALUES(?,?,?,?)";
            PreparedStatement aps=conn.prepareStatement(accquery);
            aps.setInt(1,nextacc_id);
            aps.setString(2,acc_type);
            aps.setDouble(3,init_bal);
            aps.setInt(4,cid);
            aps.executeUpdate();
            request.setAttribute("success", "New account created for the customer");
            request.getRequestDispatcher("managerDashboard.jsp").forward(request, response);
            
        }catch(SQLException e){
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error creating account");
            request.getRequestDispatcher("createAccount.jsp").forward(request, response);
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
