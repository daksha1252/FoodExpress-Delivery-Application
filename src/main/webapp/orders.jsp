<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="com.tap.Model.Order"%>
<%@page import="com.tap.Model.Menu"%>
<%@page import="com.tap.DAOImp.OrderItemDAOImp"%>
<%@page import="com.tap.DAOImp.MenuDAOImp"%>
<%@page import="com.tap.Model.OrderItem"%>
<%@page import="com.tap.Model.User"%>
<%@page import="java.util.List"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Orders | CraveDrop</title>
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

/* Clearfix for flat alignment compatibility rules */
nav::after, .container::after, .card::after, .order-header::after,
	.order-meta::after, .order-footer::after {
	content: "";
	clear: both;
	display: table;
}

/* --- APPLE-STYLE DROPDOWN MENU CONFIGURATION --- */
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
	text-align: left;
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
	text-align: left;
}

.dropdown-content a:hover {
	background: rgba(255, 107, 53, 0.06);
	color: #FF6B35;
	padding-left: 24px;
}

/* --- HISTORIC ORDERS CONTAINER --- */
.container {
	width: 90%;
	max-width: 720px;
	margin: 50px auto 80px auto;
}

.container h1 {
	margin-bottom: 30px;
	color: #2C2C2C;
	font-size: 32px;
	font-weight: 800;
	letter-spacing: -0.8px;
}

/* --- AIRBNB SLIM RECEIPT CARDS --- */
.card {
	background: #ffffff;
	padding: 26px 30px;
	border-radius: 24px;
	box-shadow: 0 4px 20px rgba(44, 44, 44, 0.02);
	border: 1px solid rgba(44, 44, 44, 0.04);
	margin-bottom: 25px;
	transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
}

.card:hover {
	transform: translateY(-4px);
	box-shadow: 0 16px 30px rgba(44, 44, 44, 0.05);
	border-color: rgba(44, 44, 44, 0.07);
}

.order-header {
	width: 100%;
	margin-bottom: 16px;
	border-bottom: 1px solid rgba(44, 44, 44, 0.05);
	padding-bottom: 14px;
}

.order-header h2 {
	float: left;
	color: #2C2C2C;
	font-size: 18px;
	font-weight: 700;
}

.status-badge {
	float: right;
	background: rgba(46, 204, 113, 0.12);
	color: #2ECC71; /* Success Green status text mapping */
	padding: 4px 12px;
	border-radius: 8px;
	font-size: 13px;
	font-weight: 700;
	text-transform: capitalize;
}

/* --- ITEMIZED LISTING VIEWS --- */
.item-row {
	margin: 10px 0;
	font-size: 15px;
	color: #334155;
	font-weight: 600;
}

.item-qty {
	color: #FF6B35;
	font-weight: 700;
	margin-left: 4px;
}

/* --- METADATA SECTIONS --- */
.order-meta {
	margin-top: 18px;
	padding-top: 14px;
	border-top: 1px dashed rgba(44, 44, 44, 0.08);
}

.meta-text {
	font-size: 13px;
	color: #7f8c8d;
	margin-bottom: 5px;
	font-weight: 500;
}

.meta-text strong {
	color: #2C2C2C;
}

/* --- CARD FOOTER SUMMARY TAGS --- */
.order-footer {
	margin-top: 15px;
}

.order-footer h3 {
	float: right;
	color: #FF6B35; /* CraveDrop Orange total price layer */
	font-size: 22px;
	font-weight: 800;
}

/* --- STATE: EMPTY VIEW STYLES --- */
.empty-state {
	text-align: center;
	padding: 60px 20px;
	background: #ffffff;
	border-radius: 24px;
	box-shadow: 0 4px 20px rgba(44, 44, 44, 0.02);
	border: 1px solid rgba(44, 44, 44, 0.04);
}

.empty-state h2 {
	color: #7f8c8d;
	font-weight: 600;
	font-size: 20px;
}

/* --- MINIMALIST ELEVATED FOOTER --- */
footer {
	background: #2C2C2C;
	color: #FFF9F5;
	text-align: center;
	padding: 50px 20px;
	margin-top: 120px;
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

@
keyframes dropdownFade {from { opacity:0;
	transform: translateY(10px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}

/* --- RESPONSIVE LAYER --- */
@media ( max-width : 600px) {
	nav {
		padding: 15px 4%;
	}
	.logo {
		float: none;
		display: block;
		margin-bottom: 10px;
		text-align: center;
	}
	.menu {
		float: none;
		display: block;
		text-align: center;
	}
}
</style>
</head>
<body>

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
					<a href="login.jsp">🔑 Login</a> <a href="registration.jsp">📝
						Create Account</a>
					<%
					}
					%>
				</div>
			</div>
		</div>
	</nav>

	<div class="container">
		<%
		List<Order> orders = (List<Order>) request.getAttribute("orders");
		%>

		<h1>My Orders</h1>

		<%
		if (orders != null && !orders.isEmpty()) {
			for (Order o : orders) {
		%>
		<div class="card">
			<div class="order-header">
				<h2>
					Order #<%=o.getOrderId()%></h2>
				<span class="status-badge">● <%=o.getStatus()%></span>
			</div>

			<%
			OrderItemDAOImp oidao = new OrderItemDAOImp();
			MenuDAOImp menuDao = new MenuDAOImp();

			List<OrderItem> items = oidao.getOrderItemsByOrderId(o.getOrderId());

			for (OrderItem item : items) {
				int menuId = item.getMenuId();
				Menu m = menuDao.getMenu(menuId);
				String menuName = m.getItemName();
			%>
			<p class="item-row">
				📦
				<%=menuName%>
				<span class="item-qty">× <%=item.getQuantity()%></span>
			</p>
			<%
			}
			%>

			<div class="order-meta">
				<p class="meta-text">
					Ordered On: <strong><%=o.getOrderDate()%></strong>
				</p>
				<p class="meta-text">
					Payment Mode: <strong><%=o.getPaymentMode()%></strong>
				</p>
			</div>

			<div class="order-footer">
				<h3>
					₹<%=o.getTotalPrice()%></h3>
			</div>
		</div>
		<%
		}
		} else {
		%>
		<div class="empty-state">
			<h2>😕 No orders placed yet!</h2>
		</div>
		<%
		}
		%>
	</div>

	<footer>
		<h3>CraveDrop</h3>
		<p>Good Food. Good Mood. Delivered in a snap.</p>
		<p style="margin-top: 15px;">© 2026 CraveDrop. All Rights
			Reserved.</p>
	</footer>

</body>
</html>