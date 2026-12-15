<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>E-Commerce Order Management</title>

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
	display: flex;
	justify-content: space-between;
	align-items: center;
}

header h1 {
	font-size: 25px;
}

header span {
	color: #60a5fa;
}

header p {
	font-size: 14px;
}

/* Main Container */
.container {
	width: 90%;
	max-width: 1100px;
	margin: 40px auto;
}

/* Welcome Section */
.welcome {
	text-align: center;
	margin-bottom: 35px;
}

.welcome h2 {
	font-size: 29px;
	color: #172554;
	margin-bottom: 10px;
}

.welcome p {
	color: #64748b;
}

/* Cards */
.card-container {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 25px;
}

.card {
	background: white;
	padding: 30px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

.card h2 {
	color: #172554;
	margin-bottom: 10px;
}

.card .subtitle {
	color: #64748b;
	font-size: 14px;
	margin-bottom: 25px;
}

/* Form */
.form-group {
	margin-bottom: 17px;
}

label {
	display: block;
	font-weight: bold;
	margin-bottom: 8px;
	font-size: 14px;
}

input, textarea {
	width: 100%;
	padding: 12px;
	border: 1px solid #cbd5e1;
	border-radius: 7px;
	font-size: 14px;
	outline: none;
}

input:focus, textarea:focus {
	border-color: #2563eb;
}

textarea {
	resize: vertical;
	min-height: 85px;
}

/* Buttons */
button {
	width: 100%;
	padding: 13px;
	border: none;
	border-radius: 7px;
	background: #2563eb;
	color: white;
	font-size: 15px;
	font-weight: bold;
	cursor: pointer;
	transition: 0.3s;
}

button:hover {
	background: #1d4ed8;
}

.track-card {
	height: fit-content;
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

/* Responsive */
@media ( max-width : 768px) {
	.card-container {
		grid-template-columns: 1fr;
	}
	header {
		flex-direction: column;
		gap: 10px;
		text-align: center;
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
		<p>E-Commerce Order Management System</p>
	</header>

	<div class="container">

		<!-- Welcome Section -->
		<div class="welcome">
			<h2>Welcome to EasyBuy</h2>
			<p>Place your order and track your delivery easily.</p>
		</div>

		<div class="card-container">

			<!-- Place New Order -->
			<div class="card">

				<h2>Place a New Order</h2>
				<p class="subtitle">Enter your details to place a new order.</p>

				<form action="<%=request.getContextPath()%>/order/place"
					method="post">


					<div class="form-group">
						<label>Customer Name</label> <input type="text"
							name="customerName" placeholder="Enter your full name" required>
					</div>

					<div class="form-group">
						<label>Mobile Number</label> <input type="tel" name="mobileNumber"
							placeholder="Enter mobile number" pattern="[0-9]{10}"
							maxlength="10" required>
					</div>

					<div class="form-group">
						<label>Product Name</label> <input type="text" name="productName"
							placeholder="Enter product name" required>
					</div>

					<div class="form-group">
						<label>Quantity</label> <input type="number" name="quantity"
							min="1" placeholder="Enter quantity" required>
					</div>

					<div class="form-group">
						<label>Delivery Address</label>
						<textarea name="deliveryAddress"
							placeholder="Enter complete delivery address" required></textarea>
					</div>


					<button type="submit">Place Order</button>

				</form>

			</div>

			<!-- Track Order -->
			<div class="card track-card">

				<h2>Track Your Order</h2>
				<p class="subtitle">Enter your Order ID to check the current
					delivery status.</p>

				<form action="<%=request.getContextPath()%>/order/track"
					method="post">

					<div class="form-group">
						<label>Order ID</label> <input type="number" name="orderId"
							min="1" placeholder="Enter your Order ID" required>
					</div>

					<button type="submit">Track Order</button>

				</form>

			</div>

		</div>

	</div>

	<!-- Footer -->
	<footer>
		<p>© 2026 EasyBuy | E-Commerce Order Management System</p>
	</footer>

</body>
</html>
