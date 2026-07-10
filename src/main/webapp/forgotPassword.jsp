<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Forgot Password | CraveDrop</title>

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
	/* Option 1: Twilight-amber layout shift matching the ecosystem transition states */
	background: linear-gradient(135deg, rgba(29, 24, 22, 0.92),
		rgba(44, 35, 30, 0.88)),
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
	opacity: 0.25;
	z-index: 1;
	animation: floatAmbient 13s infinite alternate ease-in-out;
}

body::before {
	top: -5%;
	left: 20%;
}

body::after {
	bottom: -5%;
	right: 20%;
	animation-delay: -6.5s;
}

/* --- THE MASTERPIECE FLOATING GLASS CARD --- */
.card {
	position: relative;
	width: 100%;
	max-width: 440px;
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
	margin-bottom: 8px;
}

p {
	font-size: 15px;
	color: #e2e8f0;
	opacity: 0.8;
	margin-bottom: 30px;
	font-weight: 400;
}

/* --- EXTREME GLASS INPUT FIELD --- */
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

input {
	width: 100%;
	padding: 16px 20px;
	background: rgba(255, 255, 255, 0.07);
	border: 1px solid rgba(255, 255, 255, 0.1);
	border-radius: 16px;
	font-size: 15px;
	color: #ffffff;
	outline: none;
	margin-bottom: 4px;
	transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
	box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.05);
}

input::placeholder {
	color: rgba(255, 255, 255, 0.4);
}

input:focus {
	background: rgba(255, 255, 255, 0.12);
	border-color: #FF6B35;
	box-shadow: 0 0 0 4px rgba(255, 107, 53, 0.25), inset 0 2px 4px
		rgba(0, 0, 0, 0.02);
}

/* --- ACTION PILL --- */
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
	margin-top: 10px;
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
.message {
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

/* --- ANIMATIONS KEYS --- */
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
</style>

</head>

<body>

	<div class="container">

		<div class="card">

			<h2>Forgot Password</h2>
			<p>Enter your registered email address below to receive a secure
				recovery link.</p>

			<%
			String msg = (String) request.getAttribute("msg");
			String error = (String) request.getAttribute("error");

			if (msg != null) {
			%>
			<div class="message">
				🎉
				<%=msg%></div>
			<%
			}

			if (error != null) {
			%>
			<div class="error">
				😕
				<%=error%></div>
			<%
			}
			%>

			<form action="callForgotPasswordServlet" method="post">

				<div class="input-group">
					<label>Email Address</label>
					<div class="input-wrapper">
						<input type="email" name="email" placeholder="name@example.com"
							required>
					</div>
				</div>

				<button type="submit">Send Reset Link</button>

			</form>

			<div class="back-link">
				<a href="login.jsp">← Back to Sign In</a>
			</div>

		</div>

	</div>

</body>
</html>