<%-- 
    Document   : createAccount
    Created on : Jul 30, 2025, 11:17:23 AM
    Author     : prasa
--%>
<%@ page import="java.util.*" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies
%>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("manager")) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<%
    String customerId = request.getParameter("customer_id"); // May be null if accessed manually
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Create account</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
              integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
        <style>
            .custom-card {
                width: 100%;
                max-width: 800px;
                background-color: transparent;
                color: rgb(247, 247, 247);
            }
            .bg-image {
                background-image: url('https://i.pinimg.com/736x/22/9d/5a/229d5adafbfca65faaca87351d94a1ed.jpg');
                background-size: cover;
                background-position: center;
                background-repeat: no-repeat;
                min-height: 100vh;
            }
        </style>
    </head>
    <body class="d-flex flex-column min-vh-100 bg-image">
        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary py-3">
            <div class="container-fluid">
                <a class="navbar-brand fs-4 fs-md-2 d-flex align-items-center" href="#">
                    <img src="https://i.pinimg.com/736x/57/e0/06/57e006610b7380ce78eb654b394ef6f4.jpg" 
                         alt="Logo" width="40" height="34" class="me-2 rounded">
                    MyBank
                </a>
             
                <div class="d-flex ms-auto align-items-center gap-2">
                    <a href="javascript:history.back()" class="text-white text-decoration-none btn btn-link text-center mb-2">Back</a>
                    <form action="LogoutServlet" method="post">
                        <button class="btn btn-danger " type="submit">Logout</button>
                    </form>
                </div>
            </div>
        </nav>

       
       
        <main class="flex-grow-1 d-flex align-items-center justify-content-center p-3">
            <div class="card shadow p-3 border border-white w-100 mt-4 custom-card">
                <div class="card-body p-4">
                    <h2 class="text-center mb-4 display-6">Create New Account</h2>
                    
                    <%
                        String error = (String) request.getAttribute("errorMessage");
                        if (error != null) {
                    %>
                    <div class="alert alert-danger mb-4">
                        <p class="mb-0"><%=error%></p>
                    </div>
                    <%
                        }
                    %>
                    
                    <form action="newAccountServlet" method="post">
                        <div class="mb-3">
                            <label for="custID" class="form-label fw-bold">Customer ID</label>
                            <% if (customerId != null && !customerId.isEmpty()) {%>
                            <input type="text" class="form-control form-control-lg" name="customer_id" 
                                   value="<%= customerId%>" readonly>
                            <% } else {%>
                            <input type="text" class="form-control form-control-lg" name="customer_id" 
                                   id="custID" placeholder="Enter Customer ID" required>
                            <% }%>
                        </div>
                        
                        <div class="mb-3">
                            <label for="accountType" class="form-label fw-bold">Account Type</label>
                            <select name="account_type" id="accountType" class="form-select form-select-lg" required>
                                <option value="">Select Account Type</option>
                                <option value="savings">Savings</option>
                            </select>
                        </div>
                        
                        <div class="mb-4">
                            <label for="balance" class="form-label fw-bold">Initial Balance</label>
                            <input type="number" class="form-control form-control-lg" id="balance" name="init_bal" 
                                   placeholder="Enter initial balance" min="0" step="0.01" required>
                        </div>
                        
                          <div class="d-flex justify-content-center gap-3 mt-4">
                            <button type="submit" class="btn btn-primary">
                                Create Account
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </main>

        <!-- Footer -->
        <footer class="bg-dark text-white text-center py-3 mt-auto">
            <div class="container">
                <p class="mb-1">&copy; 2025 MyBank. All rights reserved.</p>
                <div class="d-block d-sm-flex justify-content-center gap-2">
                    <small>Contact us: support@mybank.com</small>
                    <small class="d-none d-sm-inline">|</small>
                    <small>+91 98765 43210</small>
                </div>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
                integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
    </body>
</html>