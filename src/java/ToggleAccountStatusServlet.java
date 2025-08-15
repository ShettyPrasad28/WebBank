/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import DataBase.dbConnection;

/**
 *
 * @author prasa
 */
@WebServlet(urlPatterns = {"/ToggleAccountStatusServlet"})
public class ToggleAccountStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int accountId = Integer.parseInt(request.getParameter("accountId"));
        String currentStatus = request.getParameter("currentStatus");
        String newStatus = currentStatus.equalsIgnoreCase("enable") ? "disable" : "enable";

        try ( Connection conn = dbConnection.getConnection()) {
            String updateQuery = "UPDATE account SET status = ? WHERE account_id = ?";
            int updated;
            try ( PreparedStatement ps = conn.prepareStatement(updateQuery)) {
                ps.setString(1, newStatus);
                ps.setInt(2, accountId);
                updated = ps.executeUpdate();
            }

            if (updated > 0) {
                request.getRequestDispatcher("manageAccount.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "account status update failed");
                request.getRequestDispatcher("manageAccount.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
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
