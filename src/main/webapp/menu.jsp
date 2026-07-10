<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.List, com.tap.Model.Menu, com.tap.Model.Restaurant, com.tap.Model.User"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CraveDrop Menu | Freshly Prepared</title>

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
	background: #FFF9F5; /* Warm premium backdrop */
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

.search {
	float: left;
	margin-left: 10%;
}

.search input {
	width: 340px;
	height: 44px;
	padding: 0 20px;
	border: 1px solid rgba(44, 44, 44, 0.08);
	border-radius: 50px;
	outline: none;
	font-size: 14px;
	background: #ffffff;
	transition: all 0.3s ease;
}

.search input:focus {
	border-color: #FF6B35;
	box-shadow: 0 0 0 3px rgba(255, 107, 53, 0.12);
	width: 370px;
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

/* Clearfix for float layout structural safety */
nav::after, .restaurant-header::after, .info::after, .menu-card::after,
	.left::after, .right::after {
	content: "";
	clear: both;
	display: table;
}

/* --- CINEMATIC RESTAURANT HEADER --- */
.restaurant-header {
	position: relative;
	width: 100%;
	height: 340px;
	overflow: hidden;
}

.restaurant-header img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	filter: brightness(40%);
	transition: transform 10s ease;
}

.restaurant-header:hover img {
	transform: scale(1.04);
}

.overlay {
	position: absolute;
	top: 55%;
	left: 8%;
	transform: translateY(-50%);
	color: white;
	width: 84%;
}

.overlay h1 {
	font-size: 50px;
	font-weight: 800;
	letter-spacing: -1.5px;
	text-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
	margin-bottom: 8px;
	animation: fadeInDown 0.6s cubic-bezier(0.16, 1, 0.3, 1);
}

.overlay p {
	font-size: 20px;
	color: #FFF9F5;
	font-weight: 400;
	opacity: 0.95;
	margin-bottom: 20px;
	letter-spacing: 0.2px;
	animation: fadeInUp 0.6s cubic-bezier(0.16, 1, 0.3, 1) 0.05s both;
}

.info {
	display: block;
	animation: fadeInUp 0.6s cubic-bezier(0.16, 1, 0.3, 1) 0.1s both;
}

.rating {
	float: left;
	background: #2ECC71; /* Success Green */
	padding: 5px 12px;
	border-radius: 8px;
	color: white;
	font-weight: 700;
	font-size: 14px;
	box-shadow: 0 4px 10px rgba(46, 204, 113, 0.25);
}

.delivery-badge {
	float: left;
	margin-left: 15px;
	background: rgba(255, 179, 71, 0.2);
	color: #FFB347; /* Warm accent text */
	border: 1px solid rgba(255, 179, 71, 0.3);
	padding: 4px 12px;
	border-radius: 8px;
	font-weight: 600;
	font-size: 14px;
}

.title {
	width: 84%;
	max-width: 900px;
	margin: 50px auto 25px;
	color: #2C2C2C;
	font-size: 28px;
	font-weight: 800;
	letter-spacing: -0.5px;
}

/* --- AIRBNB MINIMALIST MENU LISTING --- */
.menu-container {
	width: 84%;
	max-width: 900px;
	margin: auto;
	margin-bottom: 80px;
}

.menu-card {
	background: white;
	border-radius: 24px;
	padding: 28px;
	margin-bottom: 30px;
	box-shadow: 0 4px 20px rgba(44, 44, 44, 0.02);
	border: 1px solid rgba(44, 44, 44, 0.04);
	transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
}

.menu-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 16px 30px rgba(44, 44, 44, 0.06);
	border-color: rgba(44, 44, 44, 0.08);
}

.left {
	float: left;
	width: 72%;
	padding-right: 20px;
}

.left h3 {
	color: #2C2C2C;
	font-size: 22px;
	font-weight: 700;
	letter-spacing: -0.3px;
	margin-bottom: 6px;
}

.price {
	color: #FF6B35; /* Brand color currency values */
	font-size: 20px;
	font-weight: 700;
	margin-bottom: 12px;
}

.description {
	color: #7f8c8d;
	font-size: 14px;
	line-height: 1.6;
	font-weight: 400;
}

.right {
	float: right;
	width: 25%;
	position: relative;
	text-align: right;
}

.right img {
	width: 155px;
	height: 130px;
	object-fit: cover;
	border-radius: 18px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
	transition: transform 0.4s ease;
}

.menu-card:hover .right img {
	transform: scale(1.03);
}

/* APPLE-STYLE BUTTON PLACED CREATIVELY ON IMAGE CORNER EDGE */
.right button {
	position: absolute;
	bottom: -12px;
	left: 50%;
	transform: translateX(-50%);
	width: 100px;
	height: 38px;
	border: 1px solid rgba(255, 107, 53, 0.2);
	border-radius: 30px;
	background: #ffffff;
	color: #FF6B35;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	box-shadow: 0 6px 15px rgba(255, 107, 53, 0.12);
	transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
	letter-spacing: 0.5px;
}

.right button:hover {
	background: #FF6B35;
	color: white;
	border-color: #FF6B35;
	box-shadow: 0 6px 15px rgba(255, 107, 53, 0.3);
	transform: translateX(-50%) scale(1.05);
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

/* --- PROFILE DROPDOWN MENU --- */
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

/* --- ANIMATIONS KEYS --- */
@
keyframes fadeInDown {from { opacity:0;
	transform: translateY(-20px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
@
keyframes fadeInUp {from { opacity:0;
	transform: translateY(20px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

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
@media ( max-width : 850px) {
	nav {
		padding: 15px 4%;
		text-align: center;
	}
	.logo {
		float: none;
		display: inline-block;
		margin-bottom: 12px;
	}
	.search {
		float: none;
		margin: 0 auto 12px auto;
		display: block;
	}
	.search input {
		width: 100%;
	}
	.menu {
		float: none;
		display: block;
		text-align: center;
	}
	.menu>a, .profile-link {
		margin: 5px 10px;
	}
	.restaurant-header {
		height: 240px;
	}
	.overlay h1 {
		font-size: 34px;
	}
	.overlay p {
		font-size: 16px;
	}
	.menu-card {
		padding: 20px;
	}
	.left {
		float: none;
		width: 100%;
		padding-right: 0;
		margin-bottom: 20px;
	}
	.right {
		float: none;
		width: 100%;
		text-align: center;
	}
	.right img {
		width: 100%;
		max-width: 260px;
		height: 160px;
	}
}
</style>
</head>
<body>

	<nav>
		<div class="logo">CraveDrop</div>

		<div class="search">
			<input type="text" placeholder="Search food items...">
		</div>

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

	<section class="restaurant-header">
		<%
		Restaurant r = (Restaurant) request.getAttribute("restaurant");
		%>
		<img src="<%=r.getImagePath()%>" alt="<%=r.getName()%> Banner">

		<div class="overlay">
			<h1><%=r.getName()%></h1>
			<p>Fresh meals crafted for every craving.</p>

			<div class="info">
				<span class="rating">★ <%=r.getRating()%></span> <span
					class="delivery-badge">🕒 <%=r.getDeliveryTime()%> mins
				</span>
			</div>
		</div>
	</section>

	<h2 class="title">Menu Items</h2>

	<div class="menu-container">
		<%
		List<Menu> menuList = (List<Menu>) request.getAttribute("allMenuById");
		for (Menu m : menuList) {
		%>
		<div class="menu-card">
			<div class="left">
				<h3><%=m.getItemName()%></h3>
				<p class="price">
					₹<%=m.getPrice()%></p>
				<p class="description"><%=m.getDescription()%></p>
			</div>

			<div class="right">
				<img src="<%=m.getImagePath()%>" alt="<%=m.getItemName()%>">

				<form action="callCartServlet">
					<input type="hidden" name="menuId" value="<%=m.getMenuId()%>">
					<input type="hidden" name="restaurantId"
						value="<%=m.getRestaurantId()%>"> <input type="hidden"
						name="quantity" value="1"> <input type="hidden"
						name="action" value="add">
					<button type="submit">ADD</button>
				</form>
			</div>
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