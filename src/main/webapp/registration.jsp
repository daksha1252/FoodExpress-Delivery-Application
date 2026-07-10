<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Account | CraveDrop</title>

<style>
/* --- ULTRA-PREMIUM TYPOGRAPHY --- */
@import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap');

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;
}

body {
	/* Option 1: Shifted atmospheric overlay: warm sunset bronze gradient angle */
	background: linear-gradient(215deg, rgba(255, 107, 53, 0.15), rgba(44, 44, 44, 0.85), rgba(27, 27, 27, 0.95)),
		url("https://images.unsplash.com/photo-1543353071-10c8ba85a904?auto=format&fit=crop&w=1600&q=80");
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
	width: 100vw;
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 40px 20px;
	overflow-x: hidden;
	position: relative;
	-webkit-font-smoothing: antialiased;
}

/* --- AMBIENT GLOW ORBS: ROTATED TO TOP-RIGHT & BOTTOM-LEFT (SUNSET GOLD ACCENT) --- */
body::before, body::after {
	content: '';
	position: absolute;
	width: 450px;
	height: 450px;
	border-radius: 50%;
	background: linear-gradient(135deg, #FFB347, #FF6B35);
	filter: blur(120px);
	opacity: 0.4;
	z-index: 1;
	animation: floatAmbient 14s infinite alternate ease-in-out;
}

body::before {
	top: -5%;
	right: 5%;
}

body::after {
	bottom: -5%;
	left: 5%;
	animation-delay: -7s;
}

/* --- THE MASTERPIECE FLOATING GLASS REGISTRATION CARD --- */
.register-container {
	position: relative;
	width: 100%;
	max-width: 520px;
	background: rgba(255, 255, 255, 0.08);
	backdrop-filter: blur(35px);
	-webkit-backdrop-filter: blur(35px);
	border: 1px solid rgba(255, 255, 255, 0.15);
	border-radius: 32px;
	padding: 45px 40px;
	box-shadow: 0 30px 60px rgba(0, 0, 0, 0.4), 
	            inset 0 1px 0 rgba(255, 255, 255, 0.2);
	z-index: 10;
	text-align: center;
	animation: premiumEntrance 0.8s cubic-bezier(0.16, 1, 0.3, 1);
}

.logo {
	font-size: 32px;
	font-weight: 800;
	color: #ffffff;
	letter-spacing: -1px;
	margin-bottom: 6px;
}

.logo span {
	color: #FF6B35;
}

.subtitle {
	font-size: 15px;
	color: #e2e8f0;
	opacity: 0.8;
	margin-bottom: 30px;
	font-weight: 400;
}

/* --- EXTREME TRANSLUCENT FORM COMPONENTS --- */
.input-group {
	margin-bottom: 20px;
	text-align: left;
}

.input-group label {
	display: block;
	margin-bottom: 6px;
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

.input-wrapper input, 
.input-wrapper textarea, 
.input-wrapper select {
	width: 100%;
	padding: 14px 18px;
	background: rgba(255, 255, 255, 0.07);
	border: 1px solid rgba(255, 255, 255, 0.1);
	border-radius: 14px;
	font-size: 15px;
	color: #ffffff;
	outline: none;
	transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
	box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.05);
}

.input-wrapper textarea {
	resize: none;
	height: 85px;
	line-height: 1.5;
}

.input-wrapper select option {
	background: #2C2C2C;
	color: #ffffff;
}

.input-wrapper input::placeholder, 
.input-wrapper textarea::placeholder {
	color: rgba(255, 255, 255, 0.4);
}

.input-wrapper input:focus, 
.input-wrapper textarea:focus, 
.input-wrapper select:focus {
	background: rgba(255, 255, 255, 0.12);
	border-color: #FF6B35;
	box-shadow: 0 0 0 4px rgba(255, 107, 53, 0.25), 
	            inset 0 2px 4px rgba(0, 0, 0, 0.02);
}

/* --- PREMIUM ERROR MESSAGE CONTAINER --- */
.error {
	background: rgba(231, 76, 60, 0.2);
	color: #ffffff;
	border: 1px solid rgba(231, 76, 60, 0.3);
	backdrop-filter: blur(10px);
	padding: 14px;
	border-radius: 14px;
	margin-bottom: 25px;
	font-size: 14px;
	font-weight: 600;
	text-align: center;
	animation: premiumEntrance 0.4s ease-out;
}

/* --- BUTTON ACTION --- */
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

.login-link {
	margin-top: 25px;
	font-size: 14px;
	color: rgba(255, 255, 255, 0.7);
}

.login-link a {
	text-decoration: none;
	color: #FFB347;
	font-weight: 700;
	transition: opacity 0.2s;
	margin-left: 4px;
}

.login-link a:hover {
	opacity: 0.85;
	text-decoration: underline;
}

/* --- SYSTEM ANIMATION ENTRANCES --- */
@keyframes premiumEntrance {
	from { 
		opacity: 0;
		transform: scale(0.96) translateY(20px);
	}
	to {
		opacity: 1;
		transform: scale(1) translateY(0);
	}
}

@keyframes floatAmbient {
	from { 
		transform: translate(0, 0) scale(1);
	}
	to {
		transform: translate(30px, -20px) scale(1.1);
	}
}

@media (max-width: 500px) {
	.register-container {
		padding: 35px 20px;
	}
}
</style>
</head>
<body>

	<div class="register-container">

		<div class="logo">
			Crave<span>Drop</span>
		</div>
		<p class="subtitle">Fresh meals crafted for every craving.</p>

		<% 
		String error = (String)request.getAttribute("error"); 
		if(error != null){ 
		%>
		<div class="error">😕 <%=error%></div>
		<% 
		} 
		%>

		<form action="callRegistrationServlet" method="post">

			<div class="input-group">
				<label>Username</label>
				<div class="input-wrapper">
					<input type="text" name="username"
						placeholder="Choose a custom handle" required>
				</div>
			</div>

			<div class="input-group">
				<label>Password</label>
				<div class="input-wrapper">
					<input type="password" name="password"
						placeholder="Create a secure password" required>
				</div>
			</div>

			<div class="input-group">
				<label>Email Address</label>
				<div class="input-wrapper">
					<input type="email" name="email" placeholder="name@example.com"
						required>
				</div>
			</div>

			<div class="input-group">
				<label>Delivery Address</label>
				<div class="input-wrapper">
					<textarea name="address"
						placeholder="Flat, building name, street, locality details..."
						required></textarea>
				</div>
			</div>

			<div class="input-group">
				<label>Account Role</label>
				<div class="input-wrapper">
					<select name="role" required>
						<option value="">Select Account Role</option>
						<option value="customer">Customer</option>
						<option value="deliveryAgent">Delivery Agent</option>
						<option value="restaurantAdmin">Restaurant Admin</option>
					</select>
				</div>
			</div>

			<button type="submit">Create Your Account</button>

		</form>

		<div class="login-link">
			Already have an account? <a href="login.jsp">Login Here →</a>
		</div>

	</div>

</body>
</html>