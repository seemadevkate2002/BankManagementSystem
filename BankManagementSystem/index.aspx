<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="BankManagementSystem.index" %>


    <!DOCTYPE html>
<html lang="en">
<head>
    <title>Online Bank Management System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to right, #0d6efd, #0a58ca);
            height: 100vh;
              
        }
        .bank-card {
            margin-top: 100px;
            border-radius: 15px;
        }
        .bank-title {
            font-weight: bold;
            color: #0d6efd;
        }
        
    </style>
</head>

<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card bank-card shadow-lg">
                <div class="card-body text-center p-5">
                    <img src="images/logo.jpg" />
                    <br /><br />
                    <h2 class="bank-title">Online Bank Management System</h2>
                    <p class="text-muted mt-3">
                        A secure and user-friendly system to manage bank accounts,
                        transactions, and customer details efficiently.
                    </p>

                    <hr>

                    <div class="d-grid gap-3 mt-4">
                        <a href="Adminlogin.aspx" class="btn btn-primary btn-lg">
                             Admin Login
                        </a>
                        <a href="Customerlogin.aspx" class="btn btn-outline-primary btn-lg">
                             Customer Login
                        </a>
                         <a href="CreateAccount.aspx" class="btn btn-outline-primary btn-lg">
                             Create New Account
                         </a>
                        <a href="first.aspx" style="background-color:greenyellow" class="btn btn-outline-primary btn-lg">
                       Go To First Page
                      </a>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>

    <p>
&nbsp;</p>

</body>
</html>

