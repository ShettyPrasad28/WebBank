<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" import="DataBase.*" %>

<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("manager")) {
        response.sendRedirect("index.jsp");
        return;
    }

    String managerEmail = (String) session.getAttribute("email");
    int managerId = -1;
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Manage Customer Accounts</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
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
                         width="40" height="34" class="me-2 rounded">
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

       

        <div class="d-flex container-fluid px-3 py-4 flex-grow-1 justify-content-center">
            <div class="row justify-content-center">
                <div class="col-12">
                    <div class="card shadow  text-light border-light custom-card" >
                        <div class="card-body">
                            <h2 class="text-center mb-4 display-6">Manage Customer Accounts</h2>

                            <%
                                try {
                                    conn = dbConnection.getConnection();

                                    // Step 1: Get manager_id using manager email
                                    String idQuery = "SELECT managerid FROM manager WHERE manager_email = ?";
                                    ps = conn.prepareStatement(idQuery);
                                    ps.setString(1, managerEmail);
                                    rs = ps.executeQuery();

                                    if (rs.next()) {
                                        managerId = rs.getInt("managerid");
                                    } else {
                                        out.println("<div class='alert alert-danger'>Manager not found.</div>");
                                        return;
                                    }

                                    rs.close();
                                    ps.close();

                                    // Step 2: Get accounts under manager
                                    String query = "SELECT a.account_id, a.account_type, a.initial_bal, a.status, c.customer_name "
                                            + "FROM account a JOIN customer c ON a.customer_id = c.customer_id "
                                            + "WHERE c.manager_id = ?";
                                    ps = conn.prepareStatement(query);
                                    ps.setInt(1, managerId);
                                    rs = ps.executeQuery();
                            %>

                            <!-- Desktop Table View -->
                            <div class="d-none d-lg-block">
                                <div class="table-responsive">
                                    <table class="table table-dark table-striped table-hover">
                                        <thead class="table-primary">
                                            <tr>
                                                <th>Account ID</th>
                                                <th>Customer Name</th>
                                                <th>Account Type</th>
                                                <th>Balance</th>
                                                <th>Status</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                boolean hasData = false;
                                                while (rs.next()) {
                                                    hasData = true;
                                                    String status = rs.getString("status");
                                            %>
                                            <tr>
                                                <td><%= rs.getInt("account_id")%></td>
                                                <td><%= rs.getString("customer_name")%></td>
                                                <td><%= rs.getString("account_type")%></td>
                                                <td>₹<%= String.format("%.2f", rs.getDouble("initial_bal"))%></td>
                                                <td>
                                                    <span class="badge <%= status.equals("enable") ? "bg-success" : "bg-danger"%>">
                                                        <%= status.equals("enable") ? "Active" : "Inactive"%>
                                                    </span>
                                                </td>
                                                <td>
                                                    <form method="post" action="ToggleAccountStatusServlet" class="d-inline">
                                                        <input type="hidden" name="accountId" value="<%= rs.getInt("account_id")%>">
                                                        <input type="hidden" name="currentStatus" value="<%= status%>">
                                                        <button type="submit" class="btn btn-sm <%= status.equals("enable") ? "btn-danger" : "btn-success"%>">
                                                            <%= status.equals("enable") ? "Disable" : "Enable"%>
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                            <% } %>
                                            <% if (!hasData) { %>
                                            <tr>
                                                <td colspan="6" class="text-center">No accounts found</td>
                                            </tr>
                                            <% } %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>

                            <!-- Mobile Card View -->
                            <div class="d-lg-none">
                                <%
                                    // Reset ResultSet for mobile view
                                    rs.close();
                                    ps.close();
                                    ps = conn.prepareStatement(query);
                                    ps.setInt(1, managerId);
                                    rs = ps.executeQuery();
                                    
                                    boolean hasMobileData = false;
                                    while (rs.next()) {
                                        hasMobileData = true;
                                        String status = rs.getString("status");
                                %>
                                <div class="card bg-secondary text-light mb-3">
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col-8">
                                                <h6 class="card-title mb-2">
                                                    <strong><%= rs.getString("customer_name")%></strong>
                                                </h6>
                                                <p class="card-text mb-1">
                                                    <small class="text-light">Account ID: #<%= rs.getInt("account_id")%></small>
                                                </p>
                                                <p class="card-text mb-1">
                                                    <small class="text-light">Type: <%= rs.getString("account_type")%></small>
                                                </p>
                                                <p class="card-text mb-2">
                                                    <strong>Balance: ₹<%= String.format("%.2f", rs.getDouble("initial_bal"))%></strong>
                                                </p>
                                                <span class="badge <%= status.equals("enable") ? "bg-success" : "bg-danger"%>">
                                                    <%= status.equals("enable") ? "Active" : "Inactive"%>
                                                </span>
                                            </div>
                                            <div class="col-4 d-flex align-items-center justify-content-end">
                                                <form method="post" action="ToggleAccountStatusServlet">
                                                    <input type="hidden" name="accountId" value="<%= rs.getInt("account_id")%>">
                                                    <input type="hidden" name="currentStatus" value="<%= status%>">
                                                    <button type="submit" class="btn btn-sm <%= status.equals("enable") ? "btn-danger" : "btn-success"%>">
                                                        <%= status.equals("enable") ? "Disable" : "Enable"%>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <% } %>
                                <% if (!hasMobileData) { %>
                                <div class="alert alert-info text-center">
                                    <h5>No accounts found</h5>
                                    <p class="mb-0">There are no customer accounts to manage at this time.</p>
                                </div>
                                <% } %>
                            </div>

                            <%
                                } catch (SQLException e) {
                                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                                } finally {
                                    if (rs != null) try {
                                        rs.close();
                                    } catch (Exception ignored) {
                                    }
                                    if (ps != null) try {
                                        ps.close();
                                    } catch (Exception ignored) {
                                    }
                                    if (conn != null) try {
                                        conn.close();
                                    } catch (Exception ignored) {
                                    }
                                }
                            %>
                        </div>
                    </div>
                </div>
            </div>
        </div>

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

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>