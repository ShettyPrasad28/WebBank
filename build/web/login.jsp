<%-- 
    Document   : login
    Created on : Jul 22, 2025, 10:58:41 AM
    Author     : prasa
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>login</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
              integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
        <style>
            .custom-card{
                width:100%;
                max-width:400px;
                background-color:transparent;
                color:rgb(249, 247, 247);
            }
            .bg-image {
                background-image: url('https://i.pinimg.com/736x/22/9d/5a/229d5adafbfca65faaca87351d94a1ed.jpg');
                background-size: cover;
                background-position: center;
                background-repeat: no-repeat;
            }
        </style>
    </head>

    <body>
       
        <%
            String role = request.getParameter("role");
            if (role == null) {
                role = "Guest"; // fallback
            }
        %>
        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary py-3 ">
            <div class="container-fluid gap-1 ">

                <a class="navbar-brand fs-2 " href="#">
                    <img src="https://i.pinimg.com/736x/57/e0/06/57e006610b7380ce78eb654b394ef6f4.jpg" alt="Logo" width="40" height="34"
                         class="d-inline-block align-text-center rounded-3 mb-1">
                    MyBank
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                        aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
            </div>
        </nav>


        <div class="d-flex justify-content-center align-items-center flex-column min-vh-100 bg-image"  >
            <div class="card shadow p-3 py-4 border border-white w-75 custom-card">
                <h2 class="text-center mb-4">Login</h2>
                <%
                    String errorMessage = (String) request.getAttribute("errorMessage");
                    if (errorMessage != null) {
                %>
                <div class="alert alert-danger" role="alert">
                    <%= errorMessage%>
                </div>
                <%
                    }
                %>
                <form action="AuthServlet" method="post"> <!--'login' maps to LoginServlet -->
                    <label for="gmail">Email Address</label>
                    <input class="m-2 form-control" type="text" id="gmail" name="mail" placeholder="Enter Email" required>

                    <label for="password">Password</label>
                    <input class="m-2 form-control" type="password" id="password" name="password"
                           placeholder="Enter Password" required>
                    <!-- <div class="d-flex justify-content-between align-items-center">
                       <div class="form-check mt-2 ms-2">
                           <input class="form-check-input" type="checkbox" id="remember">
                           <label class="form-check-label" for="remember">Remember me</label>
   
                       </div> -->
                    <a class="mt-2 ms-2" href="#" class="link-primary">Forgot password</a>
                    <!-- </div> -->
                    <input type="hidden" name="role" value="<%= role%>">
                    <button type="submit" class="btn btn-primary w-100 d-block mx-auto mt-3 ms-2">Login</button>
                </form>
            </div>
        </div>
        <footer class="bg-dark text-white text-center py-3 mt-auto">
            <div class="container">
                <p class="mb-0">&copy; 2025 MyBank. All rights reserved.</p>
                <small>Contact us: support@mybank.com | +91 98765 43210</small>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

</html>