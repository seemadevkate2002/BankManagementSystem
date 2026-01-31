<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Addcutomer.aspx.cs" Inherits="BankManagementSystem.Addcutomer" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin | Add Customer</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body {
      min-height: 100vh;
      background: linear-gradient(
        rgba(0, 0, 0, 0.65),
        rgba(0, 0, 0, 0.65)
      ),
      url("https://images.unsplash.com/photo-1521791136064-7986c2920216");
      background-size: cover;
      background-position: center;
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: Arial, sans-serif;
    }

    .customer-card {
      background: #ffffff;
      border-radius: 14px;
      padding: 35px;
      width: 100%;
      max-width: 600px;
      box-shadow: 0 18px 35px rgba(0, 0, 0, 0.4);
    }

    .customer-card h2 {
      text-align: center;
      margin-bottom: 25px;
      font-weight: 600;
      color: #212529;
    }

    .admin-badge {
      background-color: #198754;
      color: #fff;
      padding: 6px 14px;
      border-radius: 20px;
      font-size: 13px;
      display: inline-block;
      margin-bottom: 15px;
    }

    .btn-admin {
      background-color: #198754;
      border: none;
    }

    .btn-admin:hover {
      background-color: #146c43;
    }
  </style>
</head>
<body>

  <div class="customer-card">
    <div class="text-center">
      <span class="admin-badge">Admin Panel</span>
    </div>

    <h2>Add New Customer</h2>

    <form action="customerAdd.aspx" method="post">
      <!-- Customer ID -->
      <div class="mb-3">
        <label class="form-label">Customer ID</label>
        <input type="text" name="t1" class="form-control" placeholder="Auto-generated or manual">
      </div>

      <!-- Full Name -->
      <div class="mb-3">
        <label class="form-label">Full Name</label>
        <input type="text" name="t2" class="form-control" placeholder="Enter customer name">
      </div>

      <!-- accno -->
      <div class="mb-3">
        <label class="form-label">Account No</label>
        <input type="text" name="t3" class="form-control" placeholder="Account no">
      </div>

      <!-- Phone -->
      <div class="mb-3">
        <label class="form-label">Phone Number</label>
        <input type="text" name="t4" class="form-control" placeholder="Enter phone number">
      </div>

        <!-- balance -->
<div class="mb-3">
  <label class="form-label">Balance</label>
  <input type="text" name="t5" class="form-control" placeholder="Initial balance">
</div>

        <!-- Email -->
<div class="mb-3">
  <label class="form-label">Email</label>
  <input type="email" name="t6" class="form-control" placeholder="example@email.com">
</div>

     


      <!-- Buttons -->
      <div class="d-grid gap-2">
        <button type="submit" class="btn btn-admin text-white">
          Add Customer
        </button>
        
      </div>
    </form>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
