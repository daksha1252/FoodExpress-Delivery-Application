<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>



<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodExpress | Reset Password</title>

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
	display: flex;
	justify-content: center;
	align-items: center;
	min-height: 80vh;
}

.box {
	width: 430px;
	background: white;
	padding: 40px;
	border-radius: 15px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, .12);
}

.box h2 {
	text-align: center;
	color: #e23744;
	margin-bottom: 10px;
}

.box p {
	text-align: center;
	color: gray;
	margin-bottom: 30px;
}

.input-group {
	margin-bottom: 20px;
}

.input-group label {
	display: block;
	margin-bottom: 8px;
	font-weight: 600;
	color: #444;
}

.input-group input {
	width: 100%;
	padding: 13px;
	border: 1px solid #ddd;
	border-radius: 8px;
	outline: none;
	font-size: 15px;
}

.input-group input:focus {
	border-color: #e23744;
}

button {
	width: 100%;
	padding: 14px;
	border: none;
	border-radius: 8px;
	background: #e23744;
	color: white;
	font-size: 17px;
	cursor: pointer;
	transition: .3s;
}

button:hover {
	background: #c81d33;
}

.links {
	margin-top: 20px;
	text-align: center;
}

.links a {
	text-decoration: none;
	color: #e23744;
	font-weight: bold;
}

.error {
	color: red;
	text-align: center;
	margin-bottom: 20px;
}

.success {
	color: green;
	text-align: center;
	margin-bottom: 20px;
}

/* Footer */
footer {
	background: #222;
	color: white;
	text-align: center;
	padding: 20px;
}
</style>

</head>

<body>

	<nav>

		<div class="logo">FoodExpress</div>

		<div class="menu">
			<a href="callRestaurantServlet">Home</a> <a href="login.jsp">Login</a>
			<a href="registration.html">Register</a>
		</div>

	</nav>

	<%
	String token = request.getParameter("token");
	if (token == null) {
		token = "";
	}
	%>
	<div class="container">

		<div class="box">

			<h2>Reset Password</h2>

			<p>Create a new password for your account.</p>

			<%
			String error = (String) request.getAttribute("error");
			String success = (String) request.getAttribute("success");

			if (error != null) {
			%>

			<div class="error"><%=error%></div>

			<%
			}

			if (success != null) {
			%>

			<div class="success"><%=success%></div>

			<%
			}
			%>

			<form action="resetPasswordServlet" method="post">

				<input type="hidden" name="token" value="<%=token%>">

				<div class="input-group">

					<label>New Password</label> <input type="password" name="password"
						placeholder="Enter new password" required>

				</div>

				<div class="input-group">

					<label>Confirm Password</label> <input type="password"
						name="confirmPassword" placeholder="Confirm new password" required>

				</div>

				<button type="submit">Reset Password</button>

			</form>

			<div class="links">

				<a href="login.jsp">Back to Login</a>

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