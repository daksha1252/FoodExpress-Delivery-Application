<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tap.Model.Restaurant"%>
<%@ page import="com.tap.Model.User"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CraveDrop | Your Cravings, Delivered in a Snap</title>

<style>
/* --- PREMIUM SF-PRO/AIRBNB INSPIRED TYPOGRAPHY --- */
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
	background: #FFF9F5; /* Warm, premium food-oriented backdrop */
	color: #2C2C2C; /* Deep soft dark instead of pure harsh black */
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
	color: #FF6B35; /* Primary CraveDrop Orange */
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

/* Spotify-style smooth pill background effect on hover */
.menu>a:hover, .profile-link:hover {
	color: #FF6B35;
	background: rgba(255, 107, 53, 0.08);
}

/* Clearfix for structural safety in traditional document flow */
nav::after, .container::after, .top::after, .bottom::after,
	.hero-search-wrapper::after {
	content: "";
	clear: both;
	display: table;
}

/* --- MINIMALIST HIGH-IMPACT HERO SECTION --- */
.hero {
	height: 490px;
	background: linear-gradient(rgba(44, 44, 44, 0.65),
		rgba(44, 44, 44, 0.5)),
		url("https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1600&q=80");
	background-size: cover;
	background-position: center;
	text-align: center;
	padding-top: 115px;
}

.hero h1 {
	font-size: 52px;
	font-weight: 800;
	letter-spacing: -1.5px;
	color: #ffffff;
	animation: fadeInDown 0.6s cubic-bezier(0.16, 1, 0.3, 1);
	line-height: 1.2;
}

.hero .tagline-main {
	margin: 14px 0 6px 0;
	font-size: 22px;
	color: #FFB347; /* Warm Accent Color */
	font-weight: 700;
	letter-spacing: 0.5px;
	animation: fadeInUp 0.6s cubic-bezier(0.16, 1, 0.3, 1) 0.05s both;
}

.hero .tagline-sub {
	margin: 0 0 30px 0;
	font-size: 16px;
	color: #FFF9F5;
	font-weight: 400;
	opacity: 0.9;
	animation: fadeInUp 0.6s cubic-bezier(0.16, 1, 0.3, 1) 0.1s both;
}

/* CENTERED HERO SEARCH BAR */
.hero-search-wrapper {
	display: inline-block;
	width: 100%;
	max-width: 580px;
	margin: 0 auto;
	animation: fadeInUp 0.6s cubic-bezier(0.16, 1, 0.3, 1) 0.2s both;
}

.hero-search-wrapper form {
	display: block;
	position: relative;
	box-shadow: 0 20px 40px rgba(44, 44, 44, 0.15);
	border-radius: 50px;
	overflow: hidden;
}

.hero-search-wrapper input {
	width: 100%;
	height: 56px;
	padding: 0 75px 0 28px;
	border: none;
	outline: none;
	font-size: 15px;
	font-weight: 500;
	color: #2C2C2C;
	background: #ffffff;
	transition: all 0.3s;
}

.hero-search-wrapper button {
	position: absolute;
	right: 6px;
	top: 6px;
	width: 44px;
	height: 44px;
	border: none;
	border-radius: 50%;
	background: #FF6B35;
	color: white;
	font-size: 16px;
	cursor: pointer;
	transition: all 0.2s ease;
}

.hero-search-wrapper button:hover {
	background: #e65a2b;
	transform: scale(1.05);
}

/* --- APPLE-STYLE PILL FILTERS --- */
.filters {
	text-align: center;
	margin: 50px 0 30px 0;
}

.filters button {
	display: inline-block;
	padding: 10px 22px;
	margin: 5px 5px;
	border: 1px solid rgba(44, 44, 44, 0.08);
	background: #ffffff;
	color: #2C2C2C;
	font-weight: 600;
	font-size: 14px;
	border-radius: 30px;
	cursor: pointer;
	transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
}

.filters button:hover {
	background: #2C2C2C;
	color: #FFF9F5;
	transform: translateY(-1px);
	box-shadow: 0 8px 20px rgba(44, 44, 44, 0.1);
}

/* --- AIRBNB-INSPIRED MINIMALIST RESTAURANT GRID --- */
.container {
	width: 86%;
	max-width: 1200px;
	margin: 10px auto 80px auto;
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
	gap: 35px;
}

.card {
	background: #ffffff;
	border-radius: 20px;
	overflow: hidden;
	box-shadow: 0 4px 20px rgba(44, 44, 44, 0.02);
	border: 1px solid rgba(44, 44, 44, 0.04);
	transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
}

.card:hover {
	transform: translateY(-6px);
	box-shadow: 0 20px 30px rgba(44, 44, 44, 0.06);
	border-color: rgba(44, 44, 44, 0.08);
}

.img-container {
	width: 100%;
	height: 200px;
	overflow: hidden;
	position: relative;
}

.card img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: transform 0.6s cubic-bezier(0.16, 1, 0.3, 1);
}

.card:hover img {
	transform: scale(1.04);
}

.details {
	padding: 20px;
}

.top h3 {
	float: left;
	color: #2C2C2C;
	font-size: 18px;
	font-weight: 700;
	letter-spacing: -0.3px;
	max-width: 72%;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}

.rating {
	float: right;
	background: #2ECC71; /* Success Green */
	color: #ffffff;
	padding: 3px 8px;
	border-radius: 6px;
	font-size: 13px;
	font-weight: 700;
}

/* Clean, minimal cuisine chips */
.cuisine {
	display: inline-block;
	background: #FFF9F5;
	border: 1px solid rgba(255, 107, 53, 0.15);
	color: #FF6B35;
	padding: 3px 10px;
	border-radius: 6px;
	font-size: 12px;
	font-weight: 600;
	margin: 10px 0 6px 0;
	clear: both;
}

.address {
	color: #7f8c8d;
	font-size: 13px;
	margin-bottom: 16px;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}

.bottom {
	border-top: 1px solid rgba(44, 44, 44, 0.05);
	padding-top: 14px;
}

.delivery-time {
	float: left;
	color: #2C2C2C;
	font-size: 13px;
	font-weight: 600;
	background: rgba(255, 179, 71, 0.12);
	color: #cc7a00;
	padding: 4px 10px;
	border-radius: 6px;
}

.view-menu {
	float: right;
	color: #FF6B35;
	font-size: 13px;
	font-weight: 700;
	margin-top: 4px;
	transition: transform 0.2s ease;
}

.card:hover .view-menu {
	transform: translateX(3px);
}

a {
	text-decoration: none;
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

/* --- APPLE-STYLE DROPDOWN MENU --- */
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

/* --- TRANSLATION AND TRANSITION KEYFRAMES --- */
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
</style>

</head>

<body>

	<nav>
		<div class="logo">CraveDrop</div>

		<%
		User user = (User) session.getAttribute("user");
		%>

		<div class="menu">
			<a href="#">Home</a> <a href="#">Restaurants</a> <a href="cart.jsp">Cart</a>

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

	<section class="hero">
		<h1>Welcome to CraveDrop</h1>
		<p class="tagline-main">Good Food. Good Mood.</p>
		<p class="tagline-sub">Fresh meals crafted for every craving,
			delivered in a snap.</p>

		<div class="hero-search-wrapper">
			<form action="callRestaurantServlet" method="get">
				<input type="text" name="search"
					placeholder="Search for restaurants, cuisines or dishes..."
					value="<%=request.getParameter("search") == null ? "" : request.getParameter("search")%>">
				<button type="submit">🔍</button>
			</form>
		</div>
	</section>

	<div class="filters">
		<button>All</button>
		<button>Veg</button>
		<button>Non Veg</button>
		<button>Fast Delivery</button>
		<button>Rating 4+</button>
		<button>Under 30 Min</button>
	</div>

	<div class="container">
		<%
		List<Restaurant> allRestaurant = (List<Restaurant>) request.getAttribute("allRestaurant");

		if (allRestaurant == null || allRestaurant.isEmpty()) {
		%>
		<h2
			style="text-align: center; color: #7f8c8d; margin: 80px 0; grid-column: 1/-1; font-weight: 500;">
			😕 No restaurants found matching your criteria.</h2>
		<%
		} else {
		for (Restaurant r : allRestaurant) {
		%>
		<a href="menu?restaurantId=<%=r.getRestaurantId()%>">
			<div class="card">
				<div class="img-container">
					<img src="<%=r.getImagePath()%>" alt="<%=r.getName()%>">
				</div>
				<div class="details">
					<div class="top">
						<h3><%=r.getName()%></h3>
						<span class="rating">★ <%=r.getRating()%></span>
					</div>
					<div>
						<span class="cuisine"><%=r.getCuisineType()%></span>
					</div>
					<p class="address">
						📍
						<%=r.getAddress()%></p>
					<div class="bottom">
						<span class="delivery-time">🕒 <%=r.getDeliveryTime()%>
							mins
						</span> <span class="view-menu">View Menu →</span>
					</div>
				</div>
			</div>
		</a>
		<%
		}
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