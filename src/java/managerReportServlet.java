/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import DataBase.*;
import java.time.format.DateTimeFormatter;
import java.time.LocalDateTime;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author prasa
 */
@WebServlet(urlPatterns = {"/managerReportServlet"})
public class managerReportServlet extends HttpServlet {

   

   
   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
       HttpSession session=request.getSession(false);
       if(session==null || !"manager".equals(session.getAttribute("role"))){
           response.sendRedirect("index.jsp");
           return;
       }
       int accountId = Integer.parseInt(request.getParameter("accountId"));
       String duration=request.getParameter("report_type");
       
      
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
