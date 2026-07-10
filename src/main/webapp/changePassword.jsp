<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.tap.Model.User"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Change Password | CraveDrop</title>

<style>
/* --- ULTRA-PREMIUM TYPOGRAPHY --- */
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
	/* Option 1: Deep charcoal inner configuration profile setting layers */
	background: linear-gradient(135deg, rgba(22, 22, 25, 0.94),
		rgba(44, 32, 28, 0.88)),
		url("https://images.unsplash.com/photo-1543353071-10c8ba85a904?auto=format&fit=crop&w=1600&q=80");
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
	width: 100vw;
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	overflow: hidden;
	position: relative;
	-webkit-font-smoothing: antialiased;
}

/* --- DYNAMIC FLOATING AMBIENT GLOW ORBS --- */
body::before, body::after {
	content: '';
	position: absolute;
	width: 380px;
	height: 380px;
	border-radius: 50%;
	background: linear-gradient(45deg, #FF6B35, #FFB347);
	filter: blur(140px);
	opacity: 0.22;
	z-index: 1;
	animation: floatAmbient 12s infinite alternate ease-in-out;
}

body::before {
	top: -5%;
	left: 15%;
}

body::after {
	bottom: -5%;
	right: 15%;
	animation-delay: -6s;
}

/* --- THE MASTERPIECE FLOATING GLASS CARD --- */
.container {
	position: relative;
	width: 100%;
	max-width: 450px;
	background: rgba(255, 255, 255, 0.08);
	backdrop-filter: blur(35px);
	-webkit-backdrop-filter: blur(35px);
	border: 1px solid rgba(255, 255, 255, 0.15);
	border-radius: 32px;
	padding: 50px 40px;
	box-shadow: 0 30px 60px rgba(0, 0, 0, 0.4), inset 0 1px 0
		rgba(255, 255, 255, 0.2);
	z-index: 10;
	text-align: center;
	animation: premiumEntrance 0.8s cubic-bezier(0.16, 1, 0.3, 1);
}

h2 {
	font-size: 30px;
	font-weight: 800;
	color: #ffffff;
	letter-spacing: -0.8px;
	margin-bottom: 30px;
}

/* --- EXTREME TRANSLUCENT INPUT GROUPS --- */
.input-group {
	margin-bottom: 22px;
	text-align: left;
}

.input-group label {
	display: block;
	margin-bottom: 8px;
	color: #ffffff;
	font-weight: 600;
	font-size: 13px;
	letter-spacing: 0.3px;
	text-transform: uppercase;
	opacity: 0.9;
}

.input-wrapper {
	position: relative;
	width: 100%;
}

.input-group input {
	width: 100%;
	padding: 15px 18px;
	background: rgba(255, 255, 255, 0.07);
	border: 1px solid rgba(255, 255, 255, 0.1);
	border-radius: 14px;
	font-size: 15px;
	color: #ffffff;
	outline: none;
	transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
	box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.05);
}

.input-group input:focus {
	background: rgba(255, 255, 255, 0.12);
	border-color: #FF6B35;
	box-shadow: 0 0 0 4px rgba(255, 107, 53, 0.25), inset 0 2px 4px
		rgba(0, 0, 0, 0.02);
}

/* --- ACTION PILL BUTTON --- */
button {
	width: 100%;
	padding: 16px;
	border: none;
	border-radius: 30px;
	background: linear-gradient(90deg, #FF6B35, #FFB347);
	color: white;
	font-size: 16px;
	cursor: pointer;
	font-weight: 700;
	box-shadow: 0 8px 25px rgba(255, 107, 53, 0.35);
	transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
	margin-top: 15px;
	letter-spacing: 0.5px;
}

button:hover {
	transform: translateY(-2px);
	box-shadow: 0 12px 30px rgba(255, 107, 53, 0.5);
	filter: brightness(1.05);
}

.back-link {
	display: block;
	margin-top: 25px;
	font-size: 14px;
}

.back-link a {
	text-decoration: none;
	color: #ffffff;
	font-weight: 600;
	opacity: 0.75;
	transition: all 0.2s;
}

.back-link a:hover {
	opacity: 1;
	color: #FFB347;
}

/* --- NOTIFICATION BANNERS --- */
.error {
	background: rgba(231, 76, 60, 0.2);
	color: #fff;
	border: 1px solid rgba(231, 76, 60, 0.3);
	backdrop-filter: blur(10px);
	padding: 14px;
	border-radius: 14px;
	margin-bottom: 25px;
	font-size: 14px;
	font-weight: 600;
	text-align: center;
}

.success {
	background: rgba(46, 204, 113, 0.2);
	color: #fff;
	border: 1px solid rgba(46, 204, 113, 0.3);
	backdrop-filter: blur(10px);
	padding: 14px;
	border-radius: 14px;
	margin-bottom: 25px;
	font-size: 14px;
	font-weight: 600;
	text-align: center;
}

/* --- ANIMATIONS --- */
@
keyframes premiumEntrance {from { opacity:0;
	transform: scale(0.96) translateY(20px);
}

to {
	opacity: 1;
	transform: scale(1) translateY(0);
}

}
@
keyframes floatAmbient {from { transform:translate(0, 0)scale(1);
	
}

to {
	transform: translate(30px, 30px) scale(1.1);
}

}
@media ( max-width : 500px) {
	.container {
		padding: 40px 24px;
	}
}
</style>
</head>
<body>

	<div class="container">
		<%
		User user = (User) session.getAttribute("user");

		if (user == null) {
			session.setAttribute("redirectAfterLogin", "changePassword.jsp");
			response.sendRedirect("login.jsp");
			return;
		}
		%>

		<h2>Change Password</h2>

		<%
		String error = (String) request.getAttribute("error");
		String success = (String) request.getAttribute("success");

		if (error != null) {
		%>
		<p class="error">
			😕
			<%=error%></p>
		<%
		}

		if (success != null) {
		%>
		<p class="success">
			🎉
			<%=success%></p>
		<%
		}
		%>

		<form action="callChangePasswordServlet" method="post">

			<div class="input-group">
				<label>Current Password</label>
				<div class="input-wrapper">
					<input type="password" name="currentPassword"
						placeholder="••••••••" required>
				</div>
			</div>

			<div class="input-group">
				<label>New Password</label>
				<div class="input-wrapper">
					<input type="password" name="newPassword" placeholder="••••••••"
						required>
				</div>
			</div>

			<div class="input-group">
				<label>Confirm New Password</label>
				<div class="input-wrapper">
					<input type="password" name="confirmPassword"
						placeholder="••••••••" required>
				</div>
			</div>

			<button type="submit">Update Password</button>

		</form>

		<div class="back-link">
			<a href="callRestaurantServlet">← Back to Restaurants</a>
		</div>

	</div>

</body>
</html>