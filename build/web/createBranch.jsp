<%-- 
    Document   : createBranch
    Created on : Jul 25, 2025, 11:03:34 AM
    Author     : prasa
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Document</title>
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
            }
        </style>
    </head>

    <body class="d-flex flex-column min-vh-100 bg-image">
        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary py-4 px-3">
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
                    <a href="javascript:history.back()" class="text-white text-decoration-none btn btn-link text-center mb-2">Back</a>
                    <form action="LogoutServlet" method="post">
                        <button class="btn btn-danger " type="submit">Logout</button>
                    </form>
                </div>
            </div>
        </nav>

        <main class="d-flex m-3 align-items-center flex-column">
            <div class="card shadow p-3 border border-white w-100 mt-4 custom-card">
                <h2 class="text-center">Create New Branch</h2>
                <%
                    String error = (String) request.getAttribute("errorMessage");
                    if (error != null) {
                %>
                <div class="alert alert-danger">
                    <p><%=error%></p>
                    <%
                        }
                    %>
                    <form action="newBranchServlet" method="post">
                        <label class="fw-bold"for="branchid">Enter Branch-id</label>
                        <input class="m-2 form-control"type="text" name="bid" id="branchid" placeholder="Enter Branch ID">
                        <label class="fw-bold mt-2"for="branchname">Enter Branch Name</label>
                        <input class="m-2 form-control"type="text" name="bname" id="branchname" placeholder="Enter Branch Name">
                        <label class="fw-bold mt-2"for="branchlocation">Enter Branch Location</label>
                        <input class="m-2 form-control"type="text" name="bloca" id="branchlocation" placeholder="Enter Branch Location">
                        <label class="fw-bold mt-2"for="branchcode">Enter Branch IFSC-CODE</label>
                        <input class="m-2 form-control"type="text" name="bcode" id="branchcode" placeholder="Enter Branch IFSC-CODE">
                        <div class="d-flex justify-content-center gap-3 mt-4">
                            <input type="submit" class="btn btn-primary px-4" value="Create">
                        </div>

                    </form>
                </div>
        </main>



        <!-- Footer -->
        <footer class="bg-dark text-white text-center py-3 mt-auto">
            <div class="container">
                <p class="mb-0">&copy; 2025 MyBank. All rights reserved.</p>
                <small>Contact us: support@mybank.com | +91 98765 43210</small>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js"
                integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj"
        crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"
                integrity="sha384-Fy6S3B9q64WdZWQUiU+q4/2Lc9npb8tCaSX9FK7E8HnRr0Jz8D6OP9dO5Vg3Q9ct"
        crossorigin="anonymous"></script>
    </body>

</html>
