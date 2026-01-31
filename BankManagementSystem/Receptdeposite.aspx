
<%@ Import Namespace="System.DateTime" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Transaction Successful</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <l
        ink href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }
        .success-card {
            margin-top: 120px;
            border-radius: 18px;
        }
        .success-icon {
            font-size: 70px;
            color: #198754;
        }

        /* Hide buttons while printing */
        @media print {
            .no-print {
                display: none;
            }
        }
    </style>
</head>

<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card success-card shadow text-center">
                <div class="card-body p-5">

                    <i class="bi bi-check-circle-fill success-icon"></i>

                    <h3 class="mt-3 text-success">Transaction Successful</h3>

                    <p class="text-muted mt-2">
                        Your transaction has been completed successfully.
                    </p>

                    <hr>
                  <form action="SaveTras.aspx" method="post">
                    <p><strong>Transaction Type:</strong> Deposit</p>
                    <p><strong>Amount:</strong> ₹ <input type="text" name="a" value="<%=Session("amt") %>"></p>
                    <p><strong>Date & Time:</strong><input type="text" name="b" value="<%= DateTime.Now.ToString("dd-MM-yyyy HH:mm:ss") %>" />
                    </p>
                    <p><strong>Transaction ID:</strong><input type="text" name="c" value="<%=Session("accno") %>"/>
                     </p>
                    <div class="d-grid gap-2 mt-4 no-print">
                        <button onclick="window.print()" class="btn btn-success">
                            <i class="bi bi-printer"></i> Print Receipt
                        </button>
                   </form>
                        
                        <a href="index.aspx" class="btn btn-primary">
                            Go to Dashboard
                        </a>

                        <a href="Transaction.aspx" class="btn btn-outline-primary">
                            Make Another Transaction
                        </a>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
