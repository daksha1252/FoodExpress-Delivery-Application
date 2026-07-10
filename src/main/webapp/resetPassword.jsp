<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Reset Password | CraveDrop</title>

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
	/* Option 1: Deep midnight-charcoal configuration layer to securely finish the stream */
	background: linear-gradient(135deg, rgba(18, 18, 20, 0.94),
		rgba(38, 30, 28, 0.9)),
		url("https://images.unsplash.com/photo-1543353071-10c8ba85a904?auto=format&fit=crop&w=1600&q=80");
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
	width: 100vw;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	overflow-x: hidden;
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
	opacity: 0.2;
	z-index: 1;
	animation: floatAmbient 12s infinite alternate ease-in-out;
}

body::before {
	top: 10%;
	right: 15%;
}

body::after {
	bottom: 15%;
	left: 15%;
	animation-delay: -6s;
}

/* --- APPLE-STYLE GLASS NAVIGATION --- */
nav {
	display: block;
	width: 100%;
	padding: 20px 8%;
	background: rgba(255, 249, 245, 0.05);
	backdrop-filter: blur(20px);
	-webkit-backdrop-filter: blur(20px);
	border-bottom: 1px solid rgba(255, 255, 255, 0.05);
	position: relative;
	z-index: 1000;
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
	color: rgba(255, 255, 255, 0.8);
	font-weight: 600;
	font-size: 15px;
	margin-left: 35px;
	padding: 6px 14px;
	border-radius: 20px;
	transition: all 0.25s ease;
}

.menu>a:hover {
	color: #FF6B35;
	background: rgba(255, 107, 53, 0.12);
}

/* Clearfix for navigational flow alignments */
nav::after, .container::after, footer::after {
	content: "";
	clear: both;
	display: table;
}

/* --- CONTAINER & MASTER GLASS BOX --- */
.container {
	display: flex;
	justify-content: center;
	align-items: center;
	flex-grow: 1;
	padding: 50px 20px;
	position: relative;
	z-index: 10;
}

.box {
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
	text-align: center;
	animation: premiumEntrance 0.8s cubic-bezier(0.16, 1, 0.3, 1);
}

.box h2 {
	font-size: 30px;
	font-weight: 800;
	color: #ffffff;
	letter-spacing: -0.8px;
	margin-bottom: 8px;
}

.box p {
	font-size: 15px;
	color: #e2e8f0;
	opacity: 0.8;
	margin-bottom: 35px;
	font-weight: 400;
}

/* --- EXTREME TRANSLUCENT INPUT GROUPS --- */
.input-group {
	margin-bottom: 24px;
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
	padding: 16px 20px;
	background: rgba(255, 255, 255, 0.07);
	border: 1px solid rgba(255, 255, 255, 0.1);
	border-radius: 16px;
	font-size: 15px;
	color: #ffffff;
	outline: none;
	transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
	box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.05);
}

.input-group input::placeholder {
	color: rgba(255, 255, 255, 0.4);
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

.links {
	margin-top: 25px;
	font-size: 14px;
}

.links a {
	text-decoration: none;
	color: #ffffff;
	font-weight: 600;
	opacity: 0.75;
	transition: all 0.2s;
}

.links a:hover {
	opacity: 1;
	color: #FFB347;
}

/* --- APP MESSAGING ALERTS --- */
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

/* --- MINIMALIST ELEVATED FOOTER --- */
footer {
	background: #2C2C2C;
	color: #FFF9F5;
	text-align: center;
	padding: 45px 20px;
	border-top: 4px solid #FF6B35;
	position: relative;
	z-index: 100;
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
	transform: translate(-30px, 40px) scale(1.1);
}

}
@media ( max-width : 550px) {
	nav {
		padding: 15px 4%;
	}
	.box {
		padding: 40px 24px;
	}
}
</style>
</head>
<body>

	<nav>
		<div class="logo">CraveDrop</div>
		<div class="menu">
			<a href="callRestaurantServlet">Restaurants</a> <a href="login.jsp">Login</a>
			<a href="registration.html">Register</a>
		</div>
	</nav>

	<%
	String token = request.getParameter("token");
	if (token == null) {
		token = (String) request.getAttribute("token");
	}
	if (token == null) {
		token = "";
	}
	%>

	<div class="container">
		<div class="box">
			<h2>Reset Password</h2>
			<p>Create a secure new password for your account access.</p>

			<%
			String error = (String) request.getAttribute("error");
			String success = (String) request.getAttribute("success");

			if (error != null) {
			%>
			<div class="error">
				😕
				<%=error%></div>
			<%
			}
			if (success != null) {
			%>
			<div class="success">
				🎉
				<%=success%></div>
			<%
			}
			%>

			<form action="resetPasswordServlet" method="post">
				<input type="hidden" name="token" value="<%=token%>">

				<div class="input-group">
					<label>New Password</label>
					<div class="input-wrapper">
						<input type="password" name="password" placeholder="••••••••"
							required>
					</div>
				</div>

				<div class="input-group">
					<label>Confirm Password</label>
					<div class="input-wrapper">
						<input type="password" name="confirmPassword"
							placeholder="••••••••" required>
					</div>
				</div>

				<button type="submit">Reset Password</button>
			</form>

			<div class="links">
				<a href="login.jsp">← Back to Login</a>
			</div>
		</div>
	</div>

	<footer>
		<h3>CraveDrop</h3>
		<p>Good Food. Good Mood. Delivered in a snap.</p>
		<p style="margin-top: 15px;">© 2026 CraveDrop. All Rights
			Reserved.</p>
	</footer>

</body>
</html>