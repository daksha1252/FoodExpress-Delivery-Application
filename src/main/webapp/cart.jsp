<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="com.tap.Model.Cart, com.tap.Model.CartItem, com.tap.Model.User"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CraveDrop | Premium Checkout Cart</title>
<style>
/* --- PREMIUM TYPOGRAPHY INJECTION --- */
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
	background: #FFF9F5; /* Warm premium food backdrop */
	color: #2C2C2C;
	overflow-x: hidden;
	-webkit-font-smoothing: antialiased;
}

/* --- APPLE-STYLE GLASS NAVIGATION --- */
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

.menu>a, .profile-link {
	display: inline-block;
	text-decoration: none;
	color: #2C2C2C;
	font-weight: 600;
	font-size: 15px;
	margin-left: 35px;
	padding: 6px 14px;
	border-radius: 20px;
	transition: all 0.25s ease;
	position: relative;
}

.menu>a:hover, .profile-link:hover {
	color: #FF6B35;
	background: rgba(255, 107, 53, 0.08);
}

/* Clearfix wrappers for semantic flat alignments */
nav::after, .cart-container::after, .cart-card::after, .item-info::after,
	.quantity::after, .summary::after, .row::after, .buttons::after {
	content: "";
	clear: both;
	display: table;
}

/* --- TITLE & CONTAINERS (COMPACT SEAMLESS WIDTH) --- */
.heading {
	width: 90%;
	max-width: 680px;
	/* Reduced from 850px for a more refined, modern visual anchor */
	margin: 45px auto 25px auto;
	color: #2C2C2C;
	font-size: 32px;
	font-weight: 800;
	letter-spacing: -0.8px;
}

.cart-container {
	width: 90%;
	max-width: 680px;
	/* Perfectly aligns with your compact card layout strategy */
	margin: auto;
}

/* --- AIRBNB STYLE SLIM CARDS --- */
.cart-card {
	width: 100%;
	background: #ffffff;
	border-radius: 24px;
	padding: 24px 28px;
	margin-bottom: 20px;
	box-shadow: 0 4px 20px rgba(44, 44, 44, 0.02);
	border: 1px solid rgba(44, 44, 44, 0.04);
	transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
}

.cart-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 16px 30px rgba(44, 44, 44, 0.05);
	border-color: rgba(44, 44, 44, 0.07);
}

.item-info {
	display: block;
	width: 100%;
}

.item-info h3 {
	font-size: 20px;
	color: #2C2C2C;
	font-weight: 700;
	letter-spacing: -0.3px;
	float: left;
	max-width: 65%;
}

.base-price {
	font-size: 14px;
	color: #7f8c8d;
	margin-top: 6px;
	clear: both;
}

/* APPLE STYLE QUANTITY TABS BLOCK */
.quantity {
	float: right;
	margin-top: -20px;
	background: #FFF9F5;
	border: 1px solid rgba(255, 107, 53, 0.15);
	padding: 4px;
	border-radius: 30px;
	display: inline-block;
}

.quantity form {
	display: inline-block;
	vertical-align: middle;
}

.quantity span {
	display: inline-block;
	font-size: 14px;
	font-weight: 700;
	width: 28px;
	text-align: center;
	color: #2C2C2C;
	vertical-align: middle;
}

.quantity-btn {
	width: 30px;
	height: 30px;
	border: none;
	border-radius: 50%;
	background: #ffffff;
	color: #FF6B35;
	font-size: 16px;
	font-weight: 700;
	cursor: pointer;
	box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
	transition: all 0.2s;
}

.quantity-btn:hover {
	background: #FF6B35;
	color: #ffffff;
}

.total-price {
	color: #FF6B35 !important;
	font-size: 17px !important;
	font-weight: 700;
	margin-top: 18px;
	float: left;
}

/* REMOVE TRIGGER INLINE ACTIONS */
.remove-form {
	float: right;
	margin-top: 12px;
}

.remove-btn {
	background: transparent;
	color: #7f8c8d;
	border: none;
	padding: 6px 14px;
	border-radius: 20px;
	cursor: pointer;
	font-size: 13px;
	font-weight: 600;
	transition: all 0.2s;
}

.remove-btn:hover {
	background: rgba(231, 76, 60, 0.08);
	color: #E74C3C;
}

/* --- ORDER SUMMARY BLOCK --- */
.summary {
	width: 90%;
	max-width: 680px;
	margin: 35px auto;
	background: #ffffff;
	padding: 26px 30px;
	border-radius: 24px;
	box-shadow: 0 4px 20px rgba(44, 44, 44, 0.02);
	border: 1px solid rgba(44, 44, 44, 0.04);
}

.summary h2 {
	margin-bottom: 18px;
	color: #2C2C2C;
	font-size: 19px;
	font-weight: 800;
	letter-spacing: -0.4px;
}

.row {
	display: block;
	margin: 12px 0;
	font-size: 15px;
	color: #7f8c8d;
	font-weight: 500;
}

.row span:first-child {
	float: left;
}

.row span:last-child {
	float: right;
	color: #2C2C2C;
	font-weight: 700;
}

.row.grand-total-row {
	border-top: 1px dashed rgba(44, 44, 44, 0.08);
	padding-top: 16px;
	margin-top: 16px;
}

.row.grand-total-row span:first-child {
	color: #2C2C2C;
	font-size: 17px;
	font-weight: 800;
}

.row.grand-total-row span:last-child {
	color: #FF6B35;
	font-weight: 800;
	font-size: 21px;
}

/* --- ACTION BUTTONS ROW --- */
.buttons {
	width: 90%;
	max-width: 680px;
	margin: 30px auto 80px auto;
}

.shop-btn {
	float: left;
	text-decoration: none;
	background: transparent;
	border: 1px solid rgba(255, 107, 53, 0.3);
	color: #FF6B35;
	padding: 12px 24px;
	border-radius: 30px;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	transition: all 0.25s;
}

.shop-btn:hover {
	background: rgba(255, 107, 53, 0.05);
	transform: translateY(-2px);
}

.checkout-btn {
	float: right;
	text-decoration: none;
	background: #FF6B35;
	color: #ffffff;
	padding: 13px 28px;
	border: none;
	border-radius: 30px;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	box-shadow: 0 6px 18px rgba(255, 107, 53, 0.25);
	transition: all 0.25s;
}

.checkout-btn:hover {
	background: #e65a2b;
	transform: translateY(-2px);
	box-shadow: 0 8px 22px rgba(255, 107, 53, 0.35);
}

/* --- STATE: EMPTY CONTAINER STYLES --- */
.empty-cart {
	background: #ffffff;
	padding: 70px 40px;
	border-radius: 24px;
	text-align: center;
	box-shadow: 0 4px 20px rgba(44, 44, 44, 0.02);
	border: 1px solid rgba(44, 44, 44, 0.04);
}

.empty-cart h2 {
	margin-bottom: 10px;
	color: #2C2C2C;
	font-size: 22px;
	font-weight: 800;
}

.empty-cart p {
	margin-bottom: 24px;
	color: #7f8c8d;
	font-size: 14px;
}

.empty-cart .shop-btn {
	float: none;
	display: inline-block;
	background: #FF6B35;
	color: white;
	border: none;
	box-shadow: 0 6px 15px rgba(255, 107, 53, 0.2);
}

.empty-cart .shop-btn:hover {
	background: #e65a2b;
	color: white;
}

/* --- MINIMALIST ELEVATED FOOTER --- */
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

/* --- PROFILE DROPDOWN COMPONENT --- */
.dropdown {
	position: relative;
	display: inline-block;
}

.profile-link {
	cursor: pointer;
}

.dropdown::after {
	content: "";
	position: absolute;
	top: 100%;
	left: 0;
	width: 100%;
	height: 15px;
}

.dropdown-content {
	display: none;
	position: absolute;
	top: calc(100% + 12px);
	right: 0;
	width: 250px;
	background: #ffffff;
	border-radius: 16px;
	box-shadow: 0 10px 30px rgba(44, 44, 44, 0.08);
	border: 1px solid rgba(44, 44, 44, 0.06);
	overflow: hidden;
	z-index: 1000;
	animation: dropdownFade 0.25s cubic-bezier(0.16, 1, 0.3, 1);
}

.dropdown:hover .dropdown-content {
	display: block;
}

.user-info {
	padding: 20px;
	background: #FFF9F5;
	border-bottom: 1px solid rgba(44, 44, 44, 0.05);
}

.user-info h4 {
	color: #2C2C2C;
	font-size: 15px;
	font-weight: 700;
	margin-bottom: 2px;
}

.user-info p {
	color: #7f8c8d;
	font-size: 13px;
	word-break: break-word;
}

.dropdown-content a {
	display: block;
	padding: 14px 20px;
	text-decoration: none;
	color: #2C2C2C;
	font-size: 14px;
	font-weight: 500;
	transition: all 0.2s;
}

.dropdown-content a:hover {
	background: rgba(255, 107, 53, 0.06);
	color: #FF6B35;
	padding-left: 24px;
}

@
keyframes dropdownFade {from { opacity:0;
	transform: translateY(10px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}

/* --- RESPONSIVE ADJUSTMENTS --- */
@media ( max-width : 650px) {
	.quantity {
		float: none;
		margin-top: 15px;
		display: block;
		width: 112px;
	}
	.total-price {
		float: none;
		display: block;
		margin-top: 15px;
	}
	.remove-form {
		float: none;
		display: block;
		margin-top: 10px;
		text-align: left;
	}
	.shop-btn, .checkout-btn {
		float: none;
		display: block;
		width: 100%;
		text-align: center;
		margin-bottom: 15px;
	}
}
</style>
</head>
<body>

	<!-- GLASS NAVIGATION -->
	<nav>
		<div class="logo">CraveDrop</div>
		<%
		User user = (User) session.getAttribute("user");
		%>

		<div class="menu">
			<a href="callRestaurantServlet">Home</a> <a
				href="callRestaurantServlet">Restaurants</a> <a href="cart.jsp">Cart</a>

			<div class="dropdown">
				<a href="#" class="profile-link">👤 Profile</a>

				<div class="dropdown-content">
					<%
					if (user != null) {
					%>
					<div class="user-info">
						<h4><%=user.getUserName()%></h4>
						<p><%=user.getEmailId()%></p>
					</div>
					<a href="OrderServlet">📦 My Orders</a> <a
						href="changePassword.jsp">🔒 Change Password</a> <a href="logout">🚪
						Logout</a>
					<%
					} else {
					%>
					<div class="user-info">
						<h4>Guest</h4>
						<p>Welcome to CraveDrop</p>
					</div>
					<a href="login.jsp">🔑 Login</a> <a href="registration.html">📝
						Create Account</a>
					<%
					}
					%>
				</div>
			</div>
		</div>
	</nav>

	<h1 class="heading">My Cart</h1>

	<div class="cart-container">
		<%
		Cart cart = (Cart) session.getAttribute("cart");
		Integer restaurantId = (Integer) session.getAttribute("restaurantId");

		if (cart != null && !(cart.getItems().isEmpty())) {
			for (CartItem item : cart.getItems().values()) {
		%>
		<div class="cart-card">
			<div class="item-info">
				<h3><%=item.getName()%></h3>

				<!-- Apple-Style Quantity Pill -->
				<div class="quantity">
					<!-- Minus Button -->
					<form action="callCartServlet" method="post">
						<input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
						<input type="hidden" name="restaurantId"
							value="<%=item.getRestaurantId()%>">
						<%
						if (item.getQuantity() == 1) {
						%>
						<input type="hidden" name="action" value="delete">
						<%
						} else {
						%>
						<input type="hidden" name="action" value="update"> <input
							type="hidden" name="quantity" value="<%=item.getQuantity() - 1%>">
						<%
						}
						%>
						<button type="submit" class="quantity-btn">-</button>
					</form>

					<span><%=item.getQuantity()%></span>

					<!-- Plus Button -->
					<form action="callCartServlet" method="post">
						<input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
						<input type="hidden" name="restaurantId"
							value="<%=item.getRestaurantId()%>"> <input type="hidden"
							name="action" value="update"> <input type="hidden"
							name="quantity" value="<%=item.getQuantity() + 1%>">
						<button type="submit" class="quantity-btn">+</button>
					</form>
				</div>

				<p class="base-price">
					<strong>Price:</strong> ₹<%=item.getPrice()%></p>
				<p class="total-price">
					Total: ₹<%=item.getTotalPrice()%></p>

				<!-- Remove Form Action -->
				<form action="callCartServlet" method="post" class="remove-form">
					<input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
					<input type="hidden" name="restaurantId"
						value="<%=item.getRestaurantId()%>"> <input type="hidden"
						name="action" value="delete">
					<button type="submit" class="remove-btn">Remove Item</button>
				</form>
			</div>
		</div>
		<%
		}
		} else {
		%>
		<!-- Styled Empty State View -->
		<div class="empty-cart">
			<h2>Your Cart is Empty</h2>
			<p>Add delicious food from your favourite restaurant to kickstart
				your mood!</p>
			<a href="callRestaurantServlet" class="shop-btn">Browse
				Restaurants</a>
		</div>
		<%
		}
		%>
	</div>

	<!-- ORDER SUMMARY AND FOOTER CONTROLS -->
	<%
	if (cart != null && !(cart.getItems().isEmpty())) {
	%>
	<div class="summary">
		<h2>Order Summary</h2>
		<div class="row">
			<span>Total Items</span> <span><%=cart.getItems().size()%>
				items</span>
		</div>
		<div class="row grand-total-row">
			<span>Grand Total</span> <span>₹<%=cart.getTotalPrice()%></span>
		</div>
	</div>

	<div class="buttons">
		<a href="menu?restaurantId=<%=restaurantId%>" class="shop-btn">←
			Add More Items</a> <a href="callCheckoutServlet" class="checkout-btn">Proceed
			to Checkout →</a>
	</div>
	<%
	}
	%>

	<!-- PREMIUM MINIMAL FOOTER -->
	<footer>
		<h3>CraveDrop</h3>
		<p>Good Food. Good Mood. Delivered in a snap.</p>
		<p style="margin-top: 15px;">© 2026 CraveDrop. All Rights
			Reserved.</p>
	</footer>

</body>
</html>