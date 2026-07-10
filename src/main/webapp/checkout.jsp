<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.tap.Model.Cart,com.tap.Model.CartItem"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Checkout | CraveDrop</title>

<style>
/* --- PREMIUM TYPOGRAPHY LINK --- */
@import
	url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap')
	;

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont,
		sans-serif;
}

body {
	background: #FFF9F5; /* Warm food backdrop */
	color: #2C2C2C;
	overflow-x: hidden;
	-webkit-font-smoothing: antialiased;
}

/* --- APPLE-STYLE NAVIGATION --- */
nav {
	display: block;
	width: 100%;
	padding: 20px 8%;
	background: rgba(255, 249, 245, 0.85);
	backdrop-filter: blur(20px);
	-webkit-backdrop-filter: blur(20px);
	position: sticky;
	top: 0;
	z-index: 1000;
	border-bottom: 1px solid rgba(44, 44, 44, 0.05);
	box-shadow: 0 4px 30px rgba(255, 107, 53, 0.02);
}

.logo {
	float: left;
	font-size: 26px;
	color: #FF6B35; /* CraveDrop Orange */
	font-weight: 800;
	letter-spacing: -1px;
	margin-top: 2px;
}

.menu {
	float: right;
	margin-top: 4px;
}

.menu>a {
	display: inline-block;
	text-decoration: none;
	color: #2C2C2C;
	font-weight: 600;
	font-size: 15px;
	margin-left: 35px;
	padding: 6px 14px;
	border-radius: 20px;
	transition: all 0.25s ease;
}

.menu>a:hover {
	color: #FF6B35;
	background: rgba(255, 107, 53, 0.08);
}

/* Clearfix for grid structure safety adjustments */
nav::after, .container::after, .item::after, .row::after, .grand-total::after,
	footer::after {
	content: "";
	clear: both;
	display: table;
}

/* --- TWO COLUMN LAYOUT CONTROLLERS --- */
.container {
	width: 86%;
	max-width: 1100px;
	margin: 50px auto 80px auto;
	display: grid;
	grid-template-columns: 48% 48%;
	gap: 4%;
}

/* --- ORDER SUMMARY BREAKDOWN CARD --- */
.summary {
	background: #ffffff;
	padding: 30px;
	border-radius: 24px;
	box-shadow: 0 4px 20px rgba(44, 44, 44, 0.02);
	border: 1px solid rgba(44, 44, 44, 0.04);
}

.summary h2, .checkout h2 {
	margin-bottom: 24px;
	color: #2C2C2C;
	font-size: 22px;
	font-weight: 800;
	letter-spacing: -0.5px;
}

.item {
	display: block;
	width: 100%;
	padding: 18px 0;
	border-bottom: 1px solid rgba(44, 44, 44, 0.05);
}

.item-name {
	font-weight: 700;
	font-size: 16px;
	color: #2C2C2C;
	float: left;
	max-width: 70%;
}

.item-price {
	float: right;
	font-weight: 700;
	color: #2C2C2C;
	font-size: 16px;
}

.item-details {
	color: #7f8c8d;
	font-size: 13px;
	margin-top: 4px;
	clear: both;
}

.row {
	display: block;
	margin: 14px 0;
	font-size: 14px;
	color: #7f8c8d;
	font-weight: 500;
}

.row span:first-child {
	float: left;
}

.row span:last-child {
	float: right;
	color: #2C2C2C;
	font-weight: 600;
}

.grand-total {
	display: block;
	margin-top: 20px;
	padding-top: 10px;
}

.grand-total span:first-child {
	float: left;
	font-size: 18px;
	font-weight: 800;
	color: #2C2C2C;
}

.grand-total span:last-child {
	float: right;
	font-size: 24px;
	font-weight: 800;
	color: #FF6B35;
}

/* --- DELIVERY DETAILS INPUT FORM CARD --- */
.checkout {
	background: #ffffff;
	padding: 30px;
	border-radius: 24px;
	box-shadow: 0 4px 20px rgba(44, 44, 44, 0.02);
	border: 1px solid rgba(44, 44, 44, 0.04);
}

.input-group {
	margin-bottom: 22px;
}

.input-group label {
	display: block;
	margin-bottom: 8px;
	font-weight: 600;
	font-size: 14px;
	color: #2C2C2C;
}

.input-group input, .input-group textarea, .input-group select {
	width: 100%;
	padding: 14px 16px;
	border: 1px solid rgba(44, 44, 44, 0.08);
	background: #ffffff;
	border-radius: 12px;
	font-size: 14px;
	color: #2C2C2C;
	outline: none;
	transition: all 0.25s ease;
}

.input-group input:focus, .input-group textarea:focus, .input-group select:focus
	{
	border-color: #FF6B35;
	box-shadow: 0 0 0 3px rgba(255, 107, 53, 0.12);
}

textarea {
	resize: none;
	height: 95px;
}

/* SPOTIFY-STYLE TRANSACTION ACTION BUTTON */
button {
	width: 100%;
	padding: 16px;
	border: none;
	border-radius: 30px;
	background: #FF6B35;
	color: white;
	font-size: 16px;
	cursor: pointer;
	font-weight: 700;
	box-shadow: 0 6px 20px rgba(255, 107, 53, 0.25);
	transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
}

button:hover {
	background: #e65a2b;
	transform: translateY(-2px);
	box-shadow: 0 8px 25px rgba(255, 107, 53, 0.35);
}

/* --- FOOTER --- */
footer {
	background: #2C2C2C;
	color: #FFF9F5;
	text-align: center;
	padding: 50px 20px;
	margin-top: 100px;
	border-top: 4px solid #FF6B35;
}

footer h3 {
	font-size: 24px;
	font-weight: 800;
	margin-bottom: 6px;
	letter-spacing: -0.5px;
}

footer p {
	font-size: 14px;
	opacity: 0.7;
}

/* --- RESPONSIVE ADJUSTMENTS --- */
@media ( max-width : 850px) {
	.container {
		grid-template-columns: 100%;
		gap: 30px;
		width: 90%;
	}
}
</style>

</head>
<body>

	<nav>
		<div class="logo">CraveDrop</div>
		<div class="menu">
			<a href="callRestaurantServlet">Home</a> <a href="cart.jsp">Cart</a>
			<a href="#">👤 Profile</a>
		</div>
	</nav>

	<%
	Cart cart = (Cart) session.getAttribute("cart");
	%>

	<div class="container">

		<%
		double itemTotal = cart.getTotalPrice();
		double gst = itemTotal * 0.05; // 5% GST
		double deliveryFee = 40;
		double platformFee = 8;
		double grandTotal = itemTotal + gst + deliveryFee + platformFee;
		%>

		<div class="summary">
			<h2>Order Summary</h2>

			<%
			if (cart != null && !(cart.getItems().isEmpty())) {
				for (CartItem item : cart.getItems().values()) {
			%>
			<div class="item">
				<div>
					<div class="item-name">
						<%=item.getName()%>
					</div>
					<div class="item-price">
						₹<%=item.getTotalPrice()%>
					</div>
					<div class="item-details">
						Qty:
						<%=item.getQuantity()%>
						&nbsp;•&nbsp; Base: ₹<%=item.getPrice()%>
					</div>
				</div>
			</div>
			<%
			}
			%>

			<div class="row" style="margin-top: 25px;">
				<span>Item Total</span> <span>₹<%=String.format("%.2f", itemTotal)%></span>
			</div>

			<div class="row">
				<span>GST (5%)</span> <span>₹<%=String.format("%.2f", gst)%></span>
			</div>

			<div class="row">
				<span>Delivery Partner Fee</span> <span>₹<%=String.format("%.2f", deliveryFee)%></span>
			</div>

			<div class="row">
				<span>Platform Fee</span> <span>₹<%=String.format("%.2f", platformFee)%></span>
			</div>

			<hr
				style="margin: 20px 0; border: none; border-top: 1px dashed rgba(44, 44, 44, 0.1);">

			<div class="grand-total">
				<span>Grand Total</span> <span>₹<%=String.format("%.2f", grandTotal)%></span>
			</div>
			<%
			}
			session.setAttribute("grandTotal", grandTotal);
			%>
		</div>

		<div class="checkout">
			<h2>Delivery Details</h2>

			<form action="callOrderServlet" method="post">
				<div class="input-group">
					<label>Full Name</label> <input type="text" name="customerName"
						placeholder="Enter your full name" required>
				</div>

				<div class="input-group">
					<label>Phone Number</label> <input type="tel" name="phone"
						placeholder="Enter 10-digit mobile number" maxlength="10" required>
				</div>

				<div class="input-group">
					<label>Delivery Address</label>
					<textarea name="address"
						placeholder="Flat house number, building, street, area..."
						required></textarea>
				</div>

				<div class="input-group">
					<label>Payment Mode</label> <select name="paymentMode" required>
						<option value="">Select Payment Mode</option>
						<option>Cash On Delivery</option>
						<option>UPI (Google Pay / PhonePe)</option>
						<option>Credit Card</option>
						<option>Debit Card</option>
						<option>Net Banking</option>
					</select>
				</div>

				<button type="submit">Place Order</button>
			</form>
		</div>

	</div>

	<footer>
		<h3>CraveDrop</h3>
		<p>Good Food. Good Mood. Delivered in a snap.</p>
		<p style="margin-top: 15px;">© 2026 CraveDrop. All Rights
			Reserved.</p>
	</footer>

</body>
</html>