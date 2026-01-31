<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Addaccount.aspx.cs" Inherits="BankManagementSystem.Addaccount" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin | Add Account</title>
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
      url("https://images.unsplash.com/photo-1554224155-6726b3ff858f");
      background-size: cover;
      background-position: center;
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: Arial, sans-serif;
    }

    .admin-card {
      background: #ffffff;
      border-radius: 12px;
      padding: 30px;
      width: 100%;
      max-width: 550px;
      box-shadow: 0 15px 30px rgba(0, 0, 0, 0.35);
    }

    .admin-card h2 {
      text-align: center;
      margin-bottom: 25px;
      font-weight: 600;
      color: #212529;
    }

    .btn-admin {
      background-color: #0d6efd;
      border: none;
    }

    .btn-admin:hover {
      background-color: #084298;
    }

    .admin-badge {
      background-color: #0d6efd;
      color: #fff;
      padding: 6px 12px;
      border-radius: 20px;
      font-size: 13px;
      display: inline-block;
      margin-bottom: 15px;
    }
  </style>
</head>
<body>

  <div class="admin-card">
    <div class="text-center">
      <span class="admin-badge">Admin Panel</span>
    </div>

    <h2>Add New Account</h2>

    <form action="Accountadd.aspx" method="post">
      <!-- Account ID -->
      <div class="mb-3">
        <label class="form-label">Account ID</label>
        <input type="text" name="t1" class="form-control" placeholder="Auto / Manual ID">
      </div>

      <!-- Account Name -->
      <div class="mb-3">
        <label class="form-label">Account Name</label>
        <input type="text" name="t2" class="form-control" placeholder="Enter account holder name">
      </div>

      <!-- Account Type -->
      <div class="mb-3">
        <label class="form-label">Account Type</label>
        <select name="t3" class="form-select">
          <option selected disabled>Select account type</option>
          <option>Savings</option>
          <option>Current</option>
          <option>Business</option>
          <option>Student</option>
        </select>
      </div>

      <!-- Initial Balance -->
      <div class="mb-3">
        <label class="form-label">Initial Balance</label>
        <input type="number"name="t4" class="form-control" placeholder="Enter initial balance">
      </div>

      <!-- Account Status -->
      <div class="mb-4">
        <label class="form-label">Account Status</label>
        <select name="t5" class="form-select">
          <option selected>Active</option>
          <option>Inactive</option>
          <option>Suspended</option>
        </select>
      </div>

      <!-- Buttons -->
      <div class="d-grid gap-2">
        <button type="submit" class="btn btn-admin text-white">
          Add Account
        </button>
       
      </div>
    </form>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

