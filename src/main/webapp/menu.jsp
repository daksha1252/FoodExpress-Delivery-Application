<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.List, com.tap.Model.Menu, com.tap.Model.Restaurant"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Restaurant Menu</title>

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

/* RESTAURANT HEADER */
.restaurant-header {
	position: relative;
	width: 100%;
	height: 300px;
	overflow: hidden;
}

.restaurant-header img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	filter: brightness(45%);
}

.overlay {
	position: absolute;
	top: 50%;
	left: 8%;
	transform: translateY(-50%);
	color: white;
}

.overlay h1 {
	font-size: 48px;
	margin-bottom: 10px;
}

.overlay p {
	font-size: 20px;
	margin-bottom: 15px;
}

.info {
	display: flex;
	gap: 20px;
	align-items: center;
}

.rating {
	background: green;
	padding: 6px 12px;
	border-radius: 6px;
	color: white;
	font-weight: bold;
}

.title {
	width: 90%;
	margin: 40px auto 20px;
	color: #333;
	font-size: 32px;
}

/* MENU */
.menu-container {
	width: 90%;
	margin: auto;
	margin-bottom: 60px;
}

.menu-card {
	background: white;
	border-radius: 15px;
	padding: 20px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 25px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .1);
	transition: .3s;
}

.menu-card:hover {
	transform: translateY(-6px);
	box-shadow: 0 10px 20px rgba(0, 0, 0, .15);
}

.left {
	width: 70%;
}

.left h3 {
	color: #333;
	font-size: 28px;
	margin-bottom: 10px;
}

.price {
	color: #e23744;
	font-size: 24px;
	font-weight: bold;
	margin-bottom: 10px;
}

.description {
	color: #666;
	line-height: 1.6;
}

.right {
	position: relative;
}

.right img {
	width: 180px;
	height: 140px;
	object-fit: cover;
	border-radius: 12px;
}

.right button {
	position: absolute;
	bottom: -15px;
	left: 50%;
	transform: translateX(-50%);
	width: 110px;
	padding: 10px;
	border: none;
	border-radius: 8px;
	background: white;
	color: #e23744;
	font-size: 16px;
	font-weight: bold;
	cursor: pointer;
	box-shadow: 0 4px 10px rgba(0, 0, 0, .15);
	transition: .3s;
}

.right button:hover {
	background: #e23744;
	color: white;
}

/* FOOTER */
footer {
	background: #222;
	color: white;
	text-align: center;
	padding: 25px;
	margin-top: 50px;
}

/* RESPONSIVE */
@media ( max-width :900px) {
	nav {
		flex-direction: column;
		gap: 20px;
	}
	.search input {
		width: 100%;
	}
	.menu {
		flex-wrap: wrap;
		justify-content: center;
	}
	.restaurant-header {
		height: 220px;
	}
	.overlay h1 {
		font-size: 34px;
	}
	.overlay p {
		font-size: 16px;
	}
	.menu-card {
		flex-direction: column;
		align-items: flex-start;
	}
	.left {
		width: 100%;
	}
	.right {
		margin-top: 20px;
		align-self: center;
	}
	.right img {
		width: 250px;
		height: 180px;
	}
	.right button {
		bottom: -18px;
	}
}
</style>
</head>
<body>

	<!-- NAVBAR -->

	<nav>

		<div class="logo">FoodExpress</div>

		<div class="search">
			<input type="text" placeholder="Search food items...">
		</div>

		<div class="menu">
			<a href="callRestaurantServlet">Home</a> 
			<a href="callRestaurantServlet">Restaurants</a> 
			<a href="cart.jsp">Cart</a> 
			<a href="#">Profile</a>
		</div>

	</nav>

	<!-- RESTAURANT HEADER -->

	<section class="restaurant-header">
		<%
		Restaurant r = (Restaurant)request.getAttribute("restaurant");
	%>
		<img src="<%=r.getImagePath() %>" alt="Restaurant">

		<div class="overlay">

			<h1><%=r.getName() %></h1>

			<p><%=r.getCuisineType() %></p>

			<div class="info">

				<span class="rating">★ <%=r.getRating()%></span> <span><%=r.getDeliveryTime() %>
					mins</span>

			</div>

		</div>

	</section>


	<h2 class="title">Menu Items</h2>


	<div class="menu-container">

		<%
		List<Menu> menuList = (List<Menu>)request.getAttribute("allMenuById");
		for(Menu m : menuList) {
			
	%>

		<div class="menu-card">

			<div class="left">

				<h3><%=m.getItemName() %></h3>

				<p class="price"><%=m.getPrice() %></p>

				<p class="description"><%=m.getDescription() %></p>

			</div>

			<div class="right">

				<img src="<%=m.getImagePath()%>">

				<form action="callCartServlet">
					<input type="hidden" name="menuId" value=<%=m.getMenuId() %>>
					<input type="hidden" name="restaurantId" value=<%=m.getRestaurantId() %>>
					<input type="hidden" name="quantity" value="1">
					<input type="hidden" name="action" value="add">
					<button >ADD</button>
				</form>

			</div>

		</div>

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