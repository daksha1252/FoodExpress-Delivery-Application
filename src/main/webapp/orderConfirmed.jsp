<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Confirmed | CraveDrop</title>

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

/* Clearfix wrappers for fallback floats */
nav::after, .container::after, .buttons::after, footer::after {
	content: "";
	clear: both;
	display: table;
}

/* --- CONFIRMATION CARD CONTAINER --- */
.container {
	width: 100%;
	min-height: 75vh;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 40px 20px;
}

.card {
	width: 100%;
	max-width: 540px;
	background: #ffffff;
	padding: 50px 40px;
	border-radius: 28px;
	text-align: center;
	box-shadow: 0 10px 30px rgba(44, 44, 44, 0.03);
	border: 1px solid rgba(44, 44, 44, 0.04);
	animation: cardEntrance 0.6s cubic-bezier(0.16, 1, 0.3, 1);
}

/* SPOTIFY STYLE SMOOTH POP TICK COMPONENT */
.tick {
	width: 90px;
	height: 90px;
	margin: 0 auto 30px auto;
	border-radius: 50%;
	background: #2ECC71; /* Success Green */
	color: white;
	font-size: 45px;
	display: flex;
	justify-content: center;
	align-items: center;
	box-shadow: 0 8px 25px rgba(46, 204, 113, 0.3);
	animation: popCheck 0.6s cubic-bezier(0.34, 1.56, 0.64, 1) 0.2s both;
}

.card h1 {
	color: #2C2C2C;
	font-size: 32px;
	font-weight: 800;
	letter-spacing: -0.8px;
	margin-bottom: 16px;
}

.card p {
	color: #7f8c8d;
	font-size: 15px;
	margin: 12px 0;
	line-height: 1.6;
	font-weight: 500;
}

.order-id {
	background: #FFF9F5;
	border: 1px dashed rgba(255, 107, 53, 0.3);
	color: #FF6B35;
	padding: 16px;
	border-radius: 16px;
	font-size: 16px;
	font-weight: 700;
	margin: 30px 0;
	letter-spacing: 0.2px;
}

.buttons {
	display: block;
	margin-top: 20px;
}

/* APPLE STYLE MAIN NAVIGATION ACTIONS BUTTON */
.btn.home {
	display: inline-block;
	text-decoration: none;
	background: #FF6B35;
	color: white;
	padding: 14px 36px;
	border-radius: 30px;
	font-size: 15px;
	font-weight: 700;
	box-shadow: 0 6px 20px rgba(255, 107, 53, 0.25);
	transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
}

.btn.home:hover {
	background: #e65a2b;
	transform: translateY(-2px);
	box-shadow: 0 8px 22px rgba(255, 107, 53, 0.35);
}

/* --- MINIMALIST ELEVATED FOOTER --- */
footer {
	background: #2C2C2C;
	color: #FFF9F5;
	text-align: center;
	padding: 50px 20px;
	margin-top: 60px;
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

/* --- ANIMATIONS TIMELINES --- */
@
keyframes cardEntrance {from { opacity:0;
	transform: translateY(30px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
@
keyframes popCheck {from { opacity:0;
	transform: scale(0.6);
}

to {
	opacity: 1;
	transform: scale(1);
}
}
</style>

</head>
<body>

	<!-- GLASS NAVIGATION BAR -->
	<nav>
		<div class="logo">CraveDrop</div>
		<div class="menu">
			<a href="callRestaurantServlet">Home</a> <a href="cart.jsp">Cart</a>
			<a href="#">👤 Profile</a>
		</div>
	</nav>

	<!-- CONTENT WRAPPER -->
	<div class="container">
		<div class="card">
			<div class="tick">✓</div>

			<h1>Order Confirmed!</h1>

			<p>
				Thank you for ordering with <strong>CraveDrop</strong>.
			</p>

			<p>Your fresh meal is being crafted for your craving and will
				reach your doorstep shortly.</p>

			<div class="order-id">Order Placed Successfully 🎉</div>

			<div class="buttons">
				<a href="callRestaurantServlet" class="btn home"> Back to Home </a>
			</div>
		</div>
	</div>

	<!-- PREMIUM MINIMAL FOOTER -->
	<footer>
		<h3>CraveDrop</h3>
		<p>Good Food. Good Mood. Delivered in a snap.</p>
		<p style="margin-top: 15px;">© 2026 CraveDrop. All Rights
			Reserved.</p>
	</footer>

</body>
</html>