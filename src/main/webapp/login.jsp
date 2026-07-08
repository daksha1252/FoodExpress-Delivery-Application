<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodExpress | Login</title>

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
	box-shadow: 0 2px 10px rgba(0, 0, 0, .08);
}

.logo {
	font-size: 30px;
	color: #e23744;
	font-weight: bold;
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

/* LOGIN */
.container {
	display: flex;
	justify-content: center;
	align-items: center;
	min-height: 80vh;
}

.login-box {
	width: 420px;
	background: #fff;
	padding: 40px;
	border-radius: 15px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, .1);
}

.login-box h2 {
	text-align: center;
	color: #e23744;
	margin-bottom: 10px;
}

.login-box p {
	text-align: center;
	color: gray;
	margin-bottom: 30px;
}

.input-group {
	margin-bottom: 22px;
}

.input-group label {
	display: block;
	margin-bottom: 8px;
	color: #444;
	font-weight: 600;
}

.input-group input {
	width: 100%;
	padding: 13px;
	border: 1px solid #ddd;
	border-radius: 8px;
	outline: none;
	font-size: 15px;
	transition: .3s;
}

.input-group input:focus {
	border-color: #e23744;
}

button {
	width: 100%;
	padding: 14px;
	background: #e23744;
	color: white;
	border: none;
	border-radius: 8px;
	font-size: 17px;
	cursor: pointer;
	transition: .3s;
}

button:hover {
	background: #c81d33;
}

.links {
	display: flex;
	justify-content: space-between;
	margin-top: 20px;
}

.links a {
	text-decoration: none;
	color: #e23744;
	font-weight: 600;
}

/* FOOTER */
footer {
	background: #222;
	color: white;
	text-align: center;
	padding: 20px;
}
.error-message{
    background:#ffe6e6;
    color:#d32f2f;
    border:1px solid #ffb3b3;
    padding:12px;
    border-radius:8px;
    margin-bottom:20px;
    text-align:center;
    font-size:15px;
    font-weight:600;
}
.success {
	color: green;
	text-align: center;
	margin-bottom: 20px;
}

@media ( max-width :600px) {
	nav {
		flex-direction: column;
		gap: 15px;
	}
	.login-box {
		width: 90%;
	}
	.links {
		flex-direction: column;
		gap: 10px;
		text-align: center;
	}
}
</style>

</head>
<body>

	<nav>

		<div class="logo">FoodExpress</div>

		<div class="menu">
			<a href="#">Home</a> <a href="callRestaurantServlet">Restaurants</a>
			<a href="#">Offers</a> <a href="registration.html">Register</a>
		</div>

	</nav>

	<div class="container">

		<div class="login-box">

			<h2>Welcome Back</h2>

			<p>Login to continue ordering delicious food.</p>

			<%
			String error = (String) request.getAttribute("loginError");
			if (error != null) {
			%>

			<div class="error-message">
				<%=error%>
			</div>

			<%
			}
			String success = (String)request.getAttribute("success");
			if (success != null) {
				%>

				<div class="success"><%=success%></div>

				<%
				}
				%>
			
			
			

			<form action="callLoginServlet" method="post">

				<div class="input-group">
					<label>Email Address</label> <input type="email" name="email"
						placeholder="Enter your email" required>
				</div>

				<div class="input-group">
					<label>Password</label> <input type="password" name="password"
						placeholder="Enter your password" required>
				</div>

				<button type="submit">Login</button>

			</form>

			<div class="links">
				<a href="forgotPassword.jsp">Forgot Password?</a> <a href="registration.html">Create
					Account</a>
			</div>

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