<!DOCTYPE html>
<html lang="en">
<head>
    <title>Bank Transactions</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }
        .card {
            border-radius: 15px;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <h3 class="text-center mb-4">Customer Transactions</h3>

    <div class="row">

        <!-- Deposit -->
        <div class="col-md-4">
            <div class="card shadow">
                <div class="card-header bg-success text-white text-center">
                    <h5>Deposit</h5>
                </div>
                <div class="card-body">
                    <form action="deposite.aspx" method="post">

                        <label>Account Number</label>
                        <input type="text" name="d1" class="form-control mb-3" placeholder="Enter account number" required>

                        <label>Amount</label>
                        <input type="number" value="Deposite" name="d2" class="form-control mb-3" placeholder="Enter amount" required>

                        <button class="btn btn-success w-100">Deposit</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Withdraw -->
        <div class="col-md-4">
            <div class="card shadow">
                <div class="card-header bg-warning text-center">
                    <h5>Withdraw</h5>
                </div>
                <div class="card-body">
                    <form action="withdraw.aspx" method="post">
                        <label>Account Number</label>
                        <input type="text" name="w1"  class="form-control mb-3" placeholder="Enter account number" required>

                        <label>Amount</label>
                        <input type="number" name="w2" class="form-control mb-3" placeholder="Enter amount" required>

                        <button class="btn btn-warning w-100">Withdraw</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Transfer -->
        <div class="col-md-4">
            <div class="card shadow">
                <div class="card-header bg-primary text-white text-center">
                    <h5>Transfer</h5>
                </div>
                <div class="card-body">
                    <form action="transfer.aspx" method="post">
                        <label>From Account</label>
                        <input type="text"name="t1" class="form-control mb-2" placeholder="Your account number" required>

                        <label>To Account</label>
                        <input type="text"name="t2" class="form-control mb-2" placeholder="Beneficiary account" required>

                        <label>Amount</label>
                        <input type="number"name="t3" class="form-control mb-3" placeholder="Enter amount" required>

                        <button class="btn btn-primary w-100">Transfer</button>
                    </form>
                </div>
            </div>
        </div>

    </div>

</div>

</body>
</html>
