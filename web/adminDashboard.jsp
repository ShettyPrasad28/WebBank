<%-- 
    Document   : adminDashboard
    Created on : Jul 23, 2025, 6:11:48 PM
    Author     : prasa
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Admin</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            .bg-image {
                background-image: url('https://i.pinimg.com/736x/22/9d/5a/229d5adafbfca65faaca87351d94a1ed.jpg'); 
                background-size: cover;
                background-position: center;
                background-repeat: no-repeat;
            }
        </style>
    </head>

    <body class="d-flex flex-column min-vh-100 bg-image">
        <%
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
            response.setHeader("Pragma", "no-cache"); // HTTP 1.0
            response.setDateHeader("Expires", 0); // Proxies
        %>
        <%
            String role = (String) session.getAttribute("role");
            if (role == null || !role.equals("admin")) {
                response.sendRedirect("index.jsp");
                return;
            }
        %>
        <%
            String successMessage = (String) request.getAttribute("success");
            boolean showToast = successMessage != null;
        %>

        <div class="position-fixed bottom-0 end-0 p-4" style="z-index: 11">
            <div id="successToast" class="toast align-items-center text-bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true" 
                 <% if (showToast) { %> data-bs-autohide="false" <% } else { %> style="display: none;" <% }%>>
                <div class="d-flex">
                    <div class="toast-body">
                        <%= successMessage != null ? successMessage : ""%>
                    </div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                </div>
            </div>
        </div>




        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary py-4 px3">
            <div class="container-fluid gap-1 ">

                <a class="navbar-brand fs-2 " href="#">
                    <img src="https://i.pinimg.com/736x/57/e0/06/57e006610b7380ce78eb654b394ef6f4.jpg" alt="Logo" width="40" height="34"
                         class="d-inline-block align-text-center mb-1 rounded-3">
                    MyBank
                </a>
                <!--                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                                        aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                                    <span class="navbar-toggler-icon"></span>
                                </button>-->
                <div class="d-flex ms-auto align-items-center gap-2">
                    <form action="LogoutServlet" method="post">
                        <button class="btn btn-danger " type="submit">Logout</button>
                    </form>
                </div>
            </div>
        </nav>



        <!-- Main Content -->
        <main class="flex-grow-1 d-flex align-items-center justify-content-center py-5">
            <div class="container text-center ">
                <h2 class="mb-4 text-light fs-1">Welcome to MyBank Admin</h2>
                <h3 class="mb-4 text-light fs-2">DashBoard</h3>
                <!--                <p class="mb-4 text-light ">Please select your role to continue:</p>-->

                <div class="row justify-content-center g-3">
                    <div class="col-md-3 col-sm-6">
                        <a href="createBranch.jsp" class="btn btn-outline-primary w-100 py-3">Create Branch</a>
                    </div>
                    <div class="col-md-3 col-sm-6">
                        <a href="createManager.jsp" class="btn btn-outline-success w-100 py-3">Create Manager</a>
                    </div>
                </div>
            </div>
        </main>

        <!-- Footer -->
        <footer class="bg-dark text-white text-center py-3 mt-auto">
            <div class="container">
                <p class="mb-0">&copy; 2025 MyBank. All rights reserved.</p>
                <small>Contact us: support@mybank.com | +91 98765 43210</small>
            </div>
        </footer>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            window.addEventListener('DOMContentLoaded', function () {
                var toastElement = document.getElementById('successToast');
                if (toastElement) {
                    var toast = new bootstrap.Toast(toastElement);
                    toast.show();
                }
            });
        </script>

    </body>

</html>
