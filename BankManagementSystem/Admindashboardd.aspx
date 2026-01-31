<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admindashboardd.aspx.cs" Inherits="BankManagementSystem.Admindashboardd" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <title></title>
     <style>
     body {
         background-color: #f4f6f9;
     }
     .sidebar {
         height: 100vh;
         background-color: #0d6efd;
         color: white;
     }
     .sidebar h4 {
         padding: 20px 0;
         text-align: center;
         border-bottom: 1px solid rgba(255,255,255,0.3);
     }
     .sidebar a {
         color: white;
         padding: 15px;
         display: block;
         text-decoration: none;
     }
     .sidebar a:hover {
         background-color: #084298;
     }
     .card {
         box-shadow: 0 2px 6px rgba(0,0,0,0.1);
     }
     .img{
         width: 50px;
        border-radius:50%;
     }
     .container-fluid{
        background-image:url("images/bimg.jpg"  );
        background-repeat:no-repeat;
        background-size:cover;
      

     }
 </style>
</head>
<body>
    <div class="container-fluid">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 sidebar">
            <h4><img class="img" src="images/logo2.jpg" />  SBI Admin</h4>

            <a href="managecustomer.aspx">Manage Customer</a>
            <a href="Manageaccount.aspx">Manage Account</a>
            <a href="mtransaction.aspx">Transactions</a>
           
            <a href="index.aspx">Logout</a>
        </div>

        <!-- Main Content -->
        <div class="col-md-10 p-4">

            <h2 class="mb-4" style="color:white">Welcome to Admin Dashboard</h2>
            <br />  <br />  <br />
            <!-- Dashboard Cards -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card text-center p-3">
                        <h5>Total Customers</h5>
                        <h3><%=Session["count"]%></h3>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-center p-3">
                        <h5>Total Accounts</h5>
                        <h3><%=Session["count"]%></h3>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-center p-3">
                        <h5>Transactions</h5>
                        <h3><%=Session["count1"] %></h3>
                    </div>
                </div>
               
            </div>

                
             
           

        </div>
    </div>
</div>
</body>
</html>
