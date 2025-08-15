/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import DataBase.*;
import javax.servlet.http.*;
import java.sql.*;


@WebServlet(urlPatterns = {"/newManagerServlet"})
public class newManagerServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.jsp");
            return;
        }
        String manger_id = request.getParameter("mid");
        int mid = Integer.parseInt(manger_id);
        String branchid = request.getParameter("bid");
        int bid = Integer.parseInt(branchid);
        String manager_name = request.getParameter("mname");
        String manager_email = request.getParameter("memail");
        String password = request.getParameter("pass");

        String b_check = "SELECT COUNT(*) FROM branch WHERE branchid=?";
        try ( Connection conn = dbConnection.getConnection();  PreparedStatement ps = conn.prepareStatement(b_check)) {
            ps.setInt(1, bid);
            ResultSet rs = ps.executeQuery();
            if (!(rs.next() && rs.getInt(1) > 0)) {
                request.setAttribute("errorMessage", "Branch does not exists");
                request.getRequestDispatcher("createManager.jsp").forward(request, response);
                return;
            }

        } catch (SQLException ex) {
            ex.printStackTrace();
            request.setAttribute("errorMessage", "An internal error occurred while checking the branch.");
            request.getRequestDispatcher("createManager.jsp").forward(request, response);
            return;
        }
        String checkManagerForBranch = "SELECT COUNT(*) FROM manager WHERE bid=?";
        try ( Connection conn = dbConnection.getConnection();  PreparedStatement ps = conn.prepareStatement(checkManagerForBranch)) {
            ps.setInt(1, bid);
            ResultSet rs = ps.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                request.setAttribute("errorMessage", "This branch already has a manager assigned.");
                request.getRequestDispatcher("createManager.jsp").forward(request, response);
                return;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error checking if manager exists for branch.");
            request.getRequestDispatcher("createManager.jsp").forward(request, response);
            return;
        }

        String check = "SELECT COUNT(*) FROM manager WHERE manager_email=?";
        try ( Connection conn = dbConnection.getConnection();  PreparedStatement ps = conn.prepareStatement(check)) {
            ps.setString(1, manager_email);
            ResultSet rs = ps.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                request.setAttribute("errorMessage", "Manager and Email Already Exits");
                request.getRequestDispatcher("createManager.jsp").forward(request, response);
                return;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An internal error occurred while checking the Manager.");
            request.getRequestDispatcher("createManager.jsp").forward(request, response);
            return;
        }

        String insert = "INSERT INTO manager(managerid,managername,manager_email,password,bid) VALUES(?,?,?,?,?)";
        try ( Connection conn = dbConnection.getConnection();  PreparedStatement ps = conn.prepareStatement(insert)) {
            ps.setInt(1, mid);
            ps.setString(2, manager_name);
            ps.setString(3, manager_email);
            ps.setString(4, password);
            ps.setInt(5, bid);
            ps.executeUpdate();
            request.setAttribute("success", "new Manager created successfully");
            request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An internal error occurred while creating new Manager.");
            request.getRequestDispatcher("createManager.jsp").forward(request, response);
        }
    }

    
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
