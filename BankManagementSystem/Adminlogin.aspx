<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Adminlogin.aspx.cs" Inherits="BankManagementSystem.Admin" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Login | Bank Management System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to right, #0d6efd, #0a58ca);
            height: 100vh;
        }
        .login-card {
            margin-top: 120px;
            border-radius: 15px;
        }
        .login-title {
            color: #0d6efd;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card login-card shadow-lg">
                <div class="card-body p-5">

                    <h3 class="login-title text-center">Admin Login</h3>
                    <p class="text-center text-muted mb-4">
                        Access bank administration panel
                    </p>

                    <form action="Admincheack.aspx" method="post">
                        <div class="mb-3">
                            <label class="form-label">Admin Username</label>
                            <input type="text" name="t1" class="form-control" placeholder="Enter username" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Password</label>
                            <input type="password" name="t2" class="form-control" placeholder="Enter password" required>
                        </div>

                        <div class="d-grid mt-4">
                            <button type="submit" class="btn btn-primary btn-lg">
                                Login
                            </button>

                            <br />

                        </div>
                    </form>

                    <div class="text-center mt-3">
                        <a href="index.aspx" class="text-decoration-none">
                            ← Back to Home
                        </a>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
