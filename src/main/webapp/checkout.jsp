<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.tap.Model.Cart,com.tap.Model.CartItem"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout | FoodExpress</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', sans-serif;
}

body {
	background: #f5f5f5;
}

/* Navbar */
nav {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 18px 70px;
	background: white;
	box-shadow: 0 2px 10px rgba(0, 0, 0, .08);
}

.logo {
	font-size: 30px;
	font-weight: bold;
	color: #e23744;
}

.menu {
	display: flex;
	gap: 30px;
}

.menu a {
	text-decoration: none;
	color: #444;
	font-weight: 600;
}

.menu a:hover {
	color: #e23744;
}

/* Container */
.container {
	width: 85%;
	margin: 40px auto;
	display: grid;
	grid-template-columns: 55% 40%;
	gap: 40px;
}

/* Order Summary */
.summary {
	background: white;
	padding: 25px;
	border-radius: 15px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .08);
}

.summary h2 {
	margin-bottom: 20px;
	color: #333;
}

.item {
	display: flex;
	justify-content: space-between;
	padding: 18px 0;
	border-bottom: 1px solid #ddd;
}

.item-name {
	font-weight: bold;
	font-size: 18px;
	color: #333;
}

.item-details {
	color: #666;
	margin-top: 6px;
}

.item-price {
	font-weight: bold;
	color: #e23744;
	font-size: 18px;
}

.row{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin:12px 0;
    font-size:17px;
    color:#555;
}

.grand-total{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-top:20px;
    font-size:24px;
    font-weight:bold;
    color:#e23744;
}

/* Form */
.checkout {
	background: white;
	padding: 25px;
	border-radius: 15px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .08);
}

.checkout h2 {
	margin-bottom: 25px;
	color: #333;
}

.input-group {
	margin-bottom: 20px;
}

.input-group label {
	display: block;
	margin-bottom: 8px;
	font-weight: 600;
}

.input-group input, .input-group textarea, .input-group select {
	width: 100%;
	padding: 13px;
	border: 1px solid #ccc;
	border-radius: 8px;
	font-size: 15px;
	outline: none;
}

textarea {
	resize: none;
	height: 90px;
}

button {
	width: 100%;
	padding: 15px;
	border: none;
	border-radius: 8px;
	background: #e23744;
	color: white;
	font-size: 17px;
	cursor: pointer;
	font-weight: bold;
	transition: .3s;
}

button:hover {
	background: #c91d2d;
}

footer {
	margin-top: 40px;
	background: #222;
	color: white;
	text-align: center;
	padding: 30px;
}
</style>

</head>
<body>

	<nav>

		<div class="logo">FoodExpress</div>

		<div class="menu">
			<a href="callRestaurantServlet">Home</a> <a href="cart.jsp">Cart</a>
			<a href="#">Profile</a>
		</div>

	</nav>

	<%
	Cart cart = (Cart) session.getAttribute("cart");
	%>

	<div class="container">

		<!-- LEFT SIDE -->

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

					<div class="item-details">
						Qty :
						<%=item.getQuantity()%>
					</div>

					<div class="item-details">
						Price : ₹<%=item.getPrice()%>
					</div>

				</div>

				<div class="item-price">
					₹<%=item.getTotalPrice()%>
				</div>

			</div>

			<%
			}
			%>

			<hr style="margin: 20px 0; border: 1px solid #eee;">

			<div class="row">
				<span>Item Total</span> <span>₹<%=String.format("%.2f", itemTotal)%></span>
			</div>

			<div class="row">
				<span>GST (5%)</span> <span>₹<%=String.format("%.2f", gst)%></span>
			</div>

			<div class="row">
				<span>Delivery Fee</span> <span>₹<%=deliveryFee%></span>
			</div>

			<div class="row">
				<span>Platform Fee</span> <span>₹<%=platformFee%></span>
			</div>

			<hr style="margin: 20px 0; border: 1px solid #ddd;">

			<div class="grand-total">

				<span>Grand Total</span> <span>₹<%=String.format("%.2f", grandTotal)%></span>

			</div>

			<%
			} 
			session.setAttribute("grandTotal",grandTotal);
			%>

		</div>

		<!-- RIGHT SIDE -->

		<div class="checkout">

			<h2>Delivery Details</h2>

			<form action="callOrderServlet" method="post">

				<div class="input-group">

					<label>Full Name</label> <input type="text" name="customerName"
						required>

				</div>

				<div class="input-group">

					<label>Phone Number</label> <input type="tel" name="phone"
						maxlength="10" required>

				</div>

				<div class="input-group">

					<label>Delivery Address</label>

					<textarea name="address" required></textarea>

				</div>

				<div class="input-group">

					<label>Payment Mode</label> <select name="paymentMode" required>

						<option value="">Select Payment Mode</option>

						<option>Cash On Delivery</option>

						<option>Phone pay</option>
						
						<option>Gpay</option>
						
						<option>Credit Card</option>

						<option>Debit Card</option>

						<option>Net Banking</option>

					</select>

				</div>

				<button type="submit" >Place Order</button>

			</form>

		</div>

	</div>

	<footer>

		<h3>FoodExpress</h3>

		<br>

		<p>Delicious food delivered to your doorstep.</p>

		<br>

		<p>© 2026 FoodExpress. All Rights Reserved.</p>

	</footer>

</body>
</html>