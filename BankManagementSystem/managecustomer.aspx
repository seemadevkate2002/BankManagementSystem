<%@ Page Language="c#" AutoEventWireup="true" CodeBehind="managecustomer.aspx.cs" Inherits="BankManagementSystem.managecustomer" %>
<%@import Namespace="System.Data.SqlClient" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Manage Customers</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .navbar-brand img {
            width: 50px;
            height: 50px;
            border-radius:50%;
        }
        .card {
            margin-top: 20px;
        }
        .table-actions button {
            margin-right: 5px;
        }
        .add-btn {
            float: right;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="images/logo2.jpg" alt="Bank Logo" >
                SBI Bank Admin
            </a>
            <span class="text-white">Admin Panel</span>
        </div>
    </nav>

    <div class="container">
        <!-- Manage Customers Card -->
        <div class="card">
            <div class="card-header bg-success text-white d-flex justify-content-between align-items-center">
                <h5>Manage Customers</h5>
                <a href="Addcutomer.aspx" class="btn btn-light add-btn">Add Customer</a>
            </div>
            <div class="card-body">
                <table class="table table-bordered table-striped">
                    <thead class="table-dark">
                        <tr>
                            <th>Customer ID</th>
                            <th>Name</th>
                            <th>AccountNumber</th>                          
                            <th>Balance</th>
                            <th>MobNo</th>
                            <th>Email</th>
                            <th>Edit User</th>
                            <th>Delete User </th>
                        </tr>
                    </thead>
                    <tbody>
                       
                          <%
                              String path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

                               SqlConnection con = new SqlConnection(path);
                               con.Open();
                               SqlCommand cmd = new SqlCommand("select * from  Customerdata ", con);

                              SqlDataReader br= cmd.ExecuteReader();
                               while (br.Read())
                              {%>
                                  
                        <tr>
                            <td><%=br["Cid"] %></td>
                            
                            <td><%=br["Cname"] %></td>
                            
                            <td><%=br["CAccountno"] %></td>
                            
                            <td><%=br["CAbalance"] %></td>

                             <td><%=br["MobNo"] %></td>

                             <td><%=br["Email"] %></td>

                            <td class="table-actions">
                                <a href="Edit.aspx?k=<%=br["Cid"] %>" class="btn btn-warning btn-sm">Edit</a>
                               
                            </td>
                             <td class="table-actions">
                               
                               <a href="Delete.aspx?k=<%=br["Cid"] %>" class="btn btn-danger btn-sm">Delete</a>
                             </td>
                        </tr>
                                 
                            <%  }
        
                             

                           %>
                       
                     
                        <!-- Add more rows as needed -->
                    </tbody>
                </table>
                   <a href="Admindashboardd.aspx" class="btn btn-danger btn-sm">Go-Back</a>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
