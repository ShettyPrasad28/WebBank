<%-- 
    Document   : index
    Created on : Jul 22, 2025, 10:26:37 AM
    Author     : prasa
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Banking Application</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
  .bg-image {
    background-image: url('https://i.pinimg.com/736x/22/9d/5a/229d5adafbfca65faaca87351d94a1ed.jpg'); /* replace with your image path */
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
  }

 
 
</style>
</head>

<body class="d-flex flex-column min-vh-100 bg-image">


    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary py-4 px3">
        <div class="container-fluid gap-1 ">
           
            <a class="navbar-brand fs-2 " href="#">
                <img src="https://i.pinimg.com/736x/57/e0/06/57e006610b7380ce78eb654b394ef6f4.jpg" alt="Logo" width="40" height="34"
                class="d-inline-block align-text-center mb-1 rounded-3">
                MyBank
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="flex-grow-1 d-flex align-items-center justify-content-center py-5">
        <div class="container text-center ">
            <h2 class="mb-4 text-light fs-1">Welcome to MyBank Portal</h2>
            <p class="mb-4 text-light ">Please select your role to continue:</p>

            <div class="row justify-content-center g-3">
                <div class="col-md-3 col-sm-6">
                    <a href="login.jsp?role=admin" class="btn btn-outline-primary w-100 py-3">Admin</a>
                </div>
                <div class="col-md-3 col-sm-6">
                    <a href="login.jsp?role=manager" class="btn btn-outline-success w-100 py-3">Manager</a>
                </div>
                <div class="col-md-3 col-sm-6">
                    <a href="login.jsp?role=customer" class="btn btn-outline-info w-100 py-3">Customer</a>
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
</body>

</html>
