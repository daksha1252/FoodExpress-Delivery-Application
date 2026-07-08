<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>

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

.container {
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
}

.card {
	width: 420px;
	background: white;
	padding: 35px;
	border-radius: 15px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .1);
}

h2 {
	text-align: center;
	color: #e23744;
	margin-bottom: 10px;
}

p {
	text-align: center;
	color: #666;
	margin-bottom: 30px;
}

input {
	width: 100%;
	padding: 14px;
	border: 1px solid #ddd;
	border-radius: 8px;
	margin-bottom: 20px;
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
}

button:hover {
	background: #c62839;
}

.message {
	text-align: center;
	color: green;
	margin-bottom: 15px;
}

.error {
	text-align: center;
	color: red;
	margin-bottom: 15px;
}
</style>

</head>

<body>

	<div class="container">

		<div class="card">

			<h2>Forgot Password</h2>

			<p>Enter your registered email.</p>

			<%
			String msg = (String) request.getAttribute("msg");
			String error = (String) request.getAttribute("error");

			if (msg != null) {
			%>

			<div class="message"><%=msg%></div>

			<%
			}

			if (error != null) {
			%>

			<div class="error"><%=error%></div>

			<%
			}
			%>

			<form action="callForgotPasswordServlet" method="post">

				<input type="email" name="email" placeholder="Enter Email" required>

				<button>Send Reset Link</button>

			</form>

		</div>

	</div>

</body>
</html>