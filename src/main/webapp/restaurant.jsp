<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tap.Model.Restaurant"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodExpress</title>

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

/* NAVBAR */
nav {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 18px 70px;
	background: #fff;
	position: sticky;
	top: 0;
	z-index: 1000;
	box-shadow: 0 2px 10px rgba(0, 0, 0, .08);
}

.logo {
	font-size: 30px;
	color: #e23744;
	font-weight: bold;
}

.search input {
	width: 350px;
	padding: 12px;
	border-radius: 8px;
	border: 1px solid #ddd;
	outline: none;
	font-size: 15px;
}

.menu {
	display: flex;
	gap: 30px;
}

.menu a {
	text-decoration: none;
	color: #444;
	font-weight: 600;
	transition: .3s;
}

.menu a:hover {
	color: #e23744;
}

/* HERO */
.hero {
	height: 350px;
	background: linear-gradient(rgba(0, 0, 0, .5), rgba(0, 0, 0, .5)),
		url("https://images.unsplash.com/photo-1504674900247-0877df9cc836");
	background-size: cover;
	background-position: center;
	display: flex;
	justify-content: center;
	align-items: center;
	flex-direction: column;
	color: white;
	text-align: center;
}

.hero h1 {
	font-size: 50px;
}

.hero p {
	margin-top: 15px;
	font-size: 20px;
}

/* FILTER */
.filters {
	display: flex;
	justify-content: center;
	gap: 15px;
	margin: 35px;
	flex-wrap: wrap;
}

.filters button {
	padding: 10px 20px;
	border: none;
	background: white;
	border-radius: 30px;
	cursor: pointer;
	box-shadow: 0 2px 6px rgba(0, 0, 0, .1);
	transition: .3s;
}

.filters button:hover {
	background: #e23744;
	color: white;
}

/* RESTAURANTS */
.container {
	width: 90%;
	margin: auto;
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(270px, 1fr));
	gap: 30px;
	margin-bottom: 50px;
}

.card {
	background: white;
	border-radius: 15px;
	overflow: hidden;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .1);
	transition: .3s;
}

.card:hover {
	transform: translateY(-10px);
	box-shadow: 0 12px 20px rgba(0, 0, 0, .2);
}

.card img {
	width: 100%;
	height: 200px;
	object-fit: cover;
	transition: .4s;
}

.card:hover img {
	transform: scale(1.08);
}

.details {
	padding: 18px;
}

.top {
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.top h3 {
	color: #333;
}

.rating {
	background: green;
	color: white;
	padding: 4px 8px;
	border-radius: 6px;
	font-size: 14px;
}

.details p {
	color: gray;
	margin: 8px 0;
}

.bottom {
	display: flex;
	justify-content: space-between;
	margin-top: 12px;
	color: #555;
	font-size: 15px;
}
a {
    text-decoration: none;
}

/* FOOTER */
footer {
	background: #222;
	color: white;
	text-align: center;
	padding: 20px;
	margin-top: 40px;
}
</style>

</head>

<body>

	<nav>

		<div class="logo">FoodExpress</div>

		<div class="search">
			<input type="text" placeholder="Search restaurants...">
		</div>

		<div class="menu">
			<a href="#">Home</a> 
			<a href="#">Restaurants</a> 
			<a href="cart.jsp">Cart</a>
			<a href="registration.html">Sign Out</a> 
			<a href="#">Profile</a>
		</div>

	</nav>

	<section class="hero">

		<h1>Discover the Best Food</h1>
		<p>Order your favourite meals at your doorstep</p>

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
			List<Restaurant> allRestaurant = (List<Restaurant>)request.getAttribute("allRestaurant");
			for(Restaurant r : allRestaurant) {
				
		%>
		<a href="menu?restaurantId=<%= r.getRestaurantId() %>">
			<div class="card">
			<img src="<%= r.getImagePath()%>">
			<div class="details">
				<div class="top">
					<h3><%= r.getName() %></h3>
					<span class="rating">★<%= r.getRating() %></span>
				</div>
				<p><%= r.getCuisineType() %></p>
				<p><%= r.getAddress() %></p>
				<div class="bottom">
					<span><%= r.getDeliveryTime() %> mins</span>
				</div>
			</div>
		</div>
		</a>
		<%
			}
		%>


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