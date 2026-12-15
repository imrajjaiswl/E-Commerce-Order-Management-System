<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>EasyBuy | Track Your Order</title>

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
	max-width: 800px;
	margin: 45px auto;
}

/* Page Heading */
.page-heading {
	text-align: center;
	margin-bottom: 30px;
}

.page-heading h2 {
	color: #172554;
	font-size: 28px;
	margin-bottom: 10px;
}

.page-heading p {
	color: #64748b;
	font-size: 14px;
}

/* Details Card */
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

/* Order Status */
.status {
	display: inline-block;
	padding: 6px 12px;
	border-radius: 20px;
	background: #dbeafe;
	color: #1d4ed8;
	font-weight: bold;
	font-size: 12px;
}

/* Error Message */
.error-card {
	background: #fff;
	border-left: 5px solid #dc2626;
	padding: 22px;
	border-radius: 8px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.06);
	color: #dc2626;
	text-align: center;
	font-weight: bold;
}

/* Home Button */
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
	margin-top: 50px;
	font-size: 13px;
}

@media ( max-width : 600px) {
	.details-card {
		padding: 18px;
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

		<!-- Page Heading -->
		<div class="page-heading">
			<h2>Track Your Order</h2>
			<p>Check your order details and current delivery status.</p>
		</div>

		<!-- Order Details -->
		<%
		if (request.getAttribute("errorMessage") != null) {
		%>

		<div class="error-card">
			<h3>Order Not Found!</h3>
			<p>${errorMessage}</p>
		</div>

		<%
		} else if (request.getAttribute("orderResponse") != null) {
		%>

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
					<th>Current Order Status</th>
					<td><span class="status"> ${orderResponse.orderStatus}
					</span></td>
				</tr>

			</table>

		</div>

		<%
		}
		%>

		<!-- Back to Home -->
		<div style="text-align: center;">
			<a class="home-btn" href="<%=request.getContextPath()%>/"> Back
				to Home </a>
		</div>

	</div>

	<!-- Footer -->
	<footer>
		<p>© 2026 EasyBuy | E-Commerce Order Management System</p>
	</footer>

</body>
</html>
