<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>EasyBuy | Order Confirmation</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: Arial, sans-serif;
}

body {
	background: #f4f6f9;
	color: #333;
}

/* Header */
header {
	background: #172554;
	color: white;
	padding: 22px 8%;
}

header h1 {
	font-size: 26px;
}

header span {
	color: #60a5fa;
}

/* Main Container */
.container {
	width: 90%;
	max-width: 750px;
	margin: 45px auto;
}

/* Success Card */
.success-card {
	background: white;
	padding: 35px;
	border-radius: 12px;
	text-align: center;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
	margin-bottom: 25px;
}

.success-icon {
	width: 65px;
	height: 65px;
	background: #dcfce7;
	color: #16a34a;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 35px;
	margin: 0 auto 18px;
}

.success-card h2 {
	color: #15803d;
	margin-bottom: 10px;
}

.success-card p {
	color: #64748b;
}

/* Order Details */
.details-card {
	background: white;
	padding: 30px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

.details-card h3 {
	color: #172554;
	margin-bottom: 22px;
}

table {
	width: 100%;
	border-collapse: collapse;
}

th, td {
	padding: 14px;
	border-bottom: 1px solid #e2e8f0;
	text-align: left;
	font-size: 14px;
}

th {
	width: 40%;
	color: #475569;
	background: #f8fafc;
}

td {
	color: #1e293b;
}

/* Status */
.status {
	color: #15803d;
	background: #dcfce7;
	padding: 6px 12px;
	border-radius: 20px;
	font-weight: bold;
	font-size: 12px;
}

/* Button */
.home-btn {
	display: inline-block;
	margin-top: 25px;
	padding: 13px 25px;
	background: #2563eb;
	color: white;
	text-decoration: none;
	border-radius: 7px;
	font-weight: bold;
	transition: 0.3s;
}

.home-btn:hover {
	background: #1d4ed8;
}

/* Footer */
footer {
	text-align: center;
	padding: 20px;
	background: #172554;
	color: #cbd5e1;
	margin-top: 45px;
	font-size: 13px;
}

@media ( max-width : 600px) {
	.success-card, .details-card {
		padding: 20px;
	}
	th, td {
		padding: 10px;
		font-size: 12px;
	}
}
</style>

</head>

<body>

	<!-- Header -->
	<header>
		<h1>
			Easy<span>Buy</span>
		</h1>
	</header>

	<div class="container">

		<!-- Success Message -->
		<div class="success-card">

			<div class="success-icon">&#10003;</div>

			<h2>Order Placed Successfully!</h2>

			<p>Thank you for shopping with EasyBuy. Your order has been
				received successfully.</p>

		</div>

		<!-- Order Details -->
		<div class="details-card">

			<h3>Order Details</h3>

			<table>

				<tr>
					<th>Order ID</th>
					<td>${orderResponse.orderId}</td>
				</tr>

				<tr>
					<th>Customer Name</th>
					<td>${orderResponse.customerName}</td>
				</tr>

				<tr>
					<th>Mobile Number</th>
					<td>${orderResponse.mobileNumber}</td>
				</tr>

				<tr>
					<th>Product Name</th>
					<td>${orderResponse.productName}</td>
				</tr>

				<tr>
					<th>Quantity</th>
					<td>${orderResponse.quantity}</td>
				</tr>

				<tr>
					<th>Delivery Address</th>
					<td>${orderResponse.deliveryAddress}</td>
				</tr>

				<tr>
					<th>Order Date</th>
					<td>${orderResponse.orderDate}</td>
				</tr>

				<tr>
					<th>Order Status</th>
					<td><span class="status"> ${orderResponse.orderStatus}
					</span></td>
				</tr>

			</table>

			<div style="text-align: center;">

				<a class="home-btn" href="<%=request.getContextPath()%>/"> Back
					to Home </a>

			</div>

		</div>

	</div>

	<!-- Footer -->
	<footer>
		<p>© 2026 EasyBuy | E-Commerce Order Management System</p>
	</footer>

</body>
</html>
