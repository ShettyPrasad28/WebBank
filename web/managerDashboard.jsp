<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("manager")) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Manager Dashboard</title>
        <meta name="viewport" content="width=device-width, initial-scale=1">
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
            String successMessage = (String) request.getAttribute("success");
            boolean showToast = successMessage != null;
        %>

        <!-- Toast for success message -->
        <div class="position-fixed bottom-0 end-0 p-4" style="z-index: 11">
            <div id="successToast" class="toast align-items-center text-bg-success border-0" role="alert"
                 aria-live="assertive" aria-atomic="true"
                 <% if (showToast) { %> data-bs-autohide="false" <% } else { %> style="display: none;" <% }%>>
                <div class="d-flex">
                    <div class="toast-body">
                        <%= successMessage != null ? successMessage : ""%>
                    </div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"
                            aria-label="Close"></button>
                </div>
            </div>
        </div>

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary py-4 px-3">
            <div class="container-fluid gap-1">
                <a class="navbar-brand fs-2" href="#">
                    <img src="https://i.pinimg.com/736x/57/e0/06/57e006610b7380ce78eb654b394ef6f4.jpg"
                         alt="Logo" width="40" height="34" class="d-inline-block align-text-center mb-1 rounded-3">
                    MyBank
                </a>
                <!--                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                                        aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                                    <span class="navbar-toggler-icon"></span>
                                </button>-->
                <div class="d-flex ms-auto align-items-center gap-2">
                    <form action="LogoutServlet" method="post">
                        <button class="btn btn-danger" type="submit">Logout</button>
                    </form>
                </div>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="flex-grow-1 d-flex align-items-center justify-content-center py-5">
            <div class="container text-center">
                <h2 class="mb-4 text-light fs-1">Welcome Manager</h2>
                <h3 class="mb-4 text-light fs-2">Dashboard</h3>

                <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-3 justify-content-center">
                    <div class="col d-grid">
                        <a href="createCustomer.jsp" class="btn btn-outline-primary btn-lg text-wrap">Add Customer</a>
                    </div>
                    <div class="col d-grid">
                        <a href="createAccount.jsp" class="btn btn-outline-success btn-lg text-wrap">Create Account</a>
                    </div>
                    <div class="col d-grid">
                        <a href="updateCustomer.jsp" class="btn btn-outline-info btn-lg text-wrap">Update Customer</a>
                    </div>
                    <div class="col d-grid">
                        <a href="manageAccount.jsp" class="btn btn-outline-warning btn-lg text-wrap">Manage Account</a>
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
