<%@ Page Language="c#" AutoEventWireup="true" CodeBehind="mtransaction.aspx.cs" Inherits="BankManagementSystem.managecustomer" %>
<%@import Namespace="System.Data.SqlClient" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Transactions</title>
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
        .filter-row {
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="images/logo2.jpg" alt="Bank Logo">
                SBI Bank Admin
            </a>
            <span class="text-white">Admin Panel</span>
        </div>
    </nav>

    <div class="container">
        <!-- Transactions Card -->
        <div class="card">
            <div class="card-header bg-warning text-white">
                <h5>Transactions</h5>
            </div>
            <div class="card-body">
                

                <!-- Transactions Table -->
                <table class="table table-bordered table-striped">
                    <thead class="table-dark">
                        <tr>
                            <th>Transaction id</th>
                            <th>Transaction Amount</th>                       
                            <th>Transaction Data</th>
                            <th>Account No</th>
                             <th>Tstatus</th>
                            <th>cname</th>
                           
                            <th>Edit</th>
                            <th>Delete</th>
                        </tr>
                    </thead>
                    <tbody>
                
                             
                          <%
                              String path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

                               SqlConnection con = new SqlConnection(path);
                               con.Open();
                               SqlCommand cmd = new SqlCommand("select * from tdata ", con);

                              SqlDataReader br= cmd.ExecuteReader();
                               while (br.Read())
                              {%>
                                  
                        <tr>
                            <td><%=br["tid"] %></td>

                            <td><%=br["tamt"] %></td>
                            
                            <td><%=br["tdate"] %></td>
                            
                            <td><%=br["accno"] %></td>
                            
                            <td><%=br["tstatus"] %></td>

                            <td><%=br["cname"] %></td>
                             <td class="table-actions">
                             <a href="tEdit.aspx?k=<%=br["tid"] %>" class="btn btn-warning btn-sm">Edit</a>
    
                             </td>
                             <td class="table-actions">
    
                             <a href="tDelete.aspx?k=<%=br["tid"] %>" class="btn btn-danger btn-sm">Delete</a>
                             </td>
                          
                        </tr>
                                 
                            <%  }
        
                             

                           %>
                       

                       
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
