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
import javax.servlet.http.*;
import DataBase.*;
import java.sql.*;

/**
 *
 * @author prasa
 */
@WebServlet(urlPatterns = {"/newBranchServlet"})
public class newBranchServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.jsp");
            return;
        }
        String branchId = request.getParameter("bid");
        String branchName = request.getParameter("bname");
        String branchLocation = request.getParameter("bloca");
        String branchcode = request.getParameter("bcode");
        int bid = Integer.parseInt(branchId);

        String check = "SELECT COUNT(*) FROM branch WHERE branchname=?";
        try ( Connection conn = dbConnection.getConnection();  PreparedStatement ps = conn.prepareStatement(check)) {
            ps.setString(1, branchName);
            ResultSet rs = ps.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                request.setAttribute("errorMessage", "Branch already exists");
                request.getRequestDispatcher("createBranch.jsp").forward(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Branch check error");
            request.getRequestDispatcher("createBranch.jsp").forward(request, response);

        }
        String insert = "INSERT INTO branch(branchid,branchname,location,ifsccode)VALUES(?,?,?,?)";
        try ( Connection conn = dbConnection.getConnection();  PreparedStatement ps = conn.prepareStatement(insert)) {
            ps.setInt(1, bid);
            ps.setString(2, branchName);
            ps.setString(3, branchLocation);
            ps.setString(4, branchcode);
            ps.executeUpdate();
            request.setAttribute("success", "new branch created successfully");
            request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("Insert branch error " + e);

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
