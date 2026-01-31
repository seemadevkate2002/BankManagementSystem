<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Login - MyBank</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: palegreen;
        }
        .login-container {
            margin-top: 100px;
        }
        .login-card {
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 30px;
            background-color: #ffffff;
        }
        .bank-logo {
            width: 80px;
            height: 80px;
            margin-bottom: 20px;
            border-radius:50%
        }
        .btn-primary {
            width: 100%;
        }
    </style>
</head>
<body>
    <div class="container login-container">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="text-center">
                    <img src="images/logo2.jpg" alt="Bank Logo" class="bank-logo">
                    <h3>Create New Account</h3>
                    <p class="text-muted">Enter your credentials to Create your account</p>
                </div>
                <div class="login-card">
                    <form id="loginForm"  action="CInfo.aspx" method="post">
                        <div class="mb-3">
                            <label for="customerID" class="form-label">Customer ID</label>
                            <input type="text" name="t1" class="form-control" id="customerID" placeholder="Enter Customer ID" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">Password</label>
                            <input type="password" name="t2" class="form-control" id="password" placeholder="Enter Password" required>
                        </div>
                             <div class="mb-3">
                             <label for="number" class="form-label">Customer Account Numer</label>
                              <input type="text" name="t3" class="form-control" id="number" placeholder="Enter Account Number" required>
                            </div>
                         <div class="mb-3">
                           <label for="name" class="form-label">Customer Name</label>
                           <input type="text" name="t4" class="form-control" id="name" placeholder="Enter Customer Name" required>
                         </div>

                         <div class="mb-3">
                        <label for="balance" class="form-label">Customer Account Balance</label>
                         <input type="text" name="t5" class="form-control" id="balance" placeholder="Enter How much ammount you want to add in account?" required>
                          </div>

                        
                        <button type="submit" class="btn btn-primary">Create Account</button>

                    </form>

                    <a href="index.aspx" class="btn btn-danger btn-sm">Go-Back</a>
                   
                    <div id="loginMessage" class="mt-3 text-center text-danger" style="display:none;">
                        Invalid Customer ID or Password
                    </div>
                </div>
                <p class="text-center mt-3 text-muted">© 2025 SBI Bank. All rights reserved.</p>
            </div>
        </div>
    </div>

   
</body>
</html>
