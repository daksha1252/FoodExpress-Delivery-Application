<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Confirmed | FoodExpress</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:#f5f5f5;
}

/* Navbar */

nav{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:18px 70px;
    background:white;
    box-shadow:0 2px 10px rgba(0,0,0,.08);
}

.logo{
    font-size:30px;
    color:#e23744;
    font-weight:bold;
}

.menu{
    display:flex;
    gap:30px;
}

.menu a{
    text-decoration:none;
    color:#444;
    font-weight:600;
}

.menu a:hover{
    color:#e23744;
}

/* Card */

.container{
    width:100%;
    min-height:80vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.card{
    width:550px;
    background:white;
    padding:50px;
    border-radius:18px;
    text-align:center;
    box-shadow:0 8px 25px rgba(0,0,0,.1);
}

.tick{
    width:100px;
    height:100px;
    margin:auto;
    border-radius:50%;
    background:#2ecc71;
    color:white;
    font-size:55px;
    display:flex;
    justify-content:center;
    align-items:center;
    margin-bottom:25px;
}

.card h1{
    color:#333;
    margin-bottom:15px;
}

.card p{
    color:#666;
    font-size:18px;
    margin:10px 0;
    line-height:1.6;
}

.order-id{
    background:#fff3f4;
    color:#e23744;
    padding:12px;
    border-radius:8px;
    font-size:20px;
    font-weight:bold;
    margin:25px 0;
}

.buttons{
    display:flex;
    justify-content:center;
    gap:20px;
    margin-top:30px;
}

.btn{
    text-decoration:none;
    color:white;
    padding:14px 28px;
    border-radius:8px;
    transition:.3s;
    font-size:17px;
}

.home{
    background:#555;
}

.home:hover{
    background:#333;
}

.orders{
    background:#e23744;
}

.orders:hover{
    background:#c91d2d;
}

/* Footer */

footer{
    background:#222;
    color:white;
    text-align:center;
    padding:25px;
}

footer p{
    margin:10px 0;
}

</style>

</head>
<body>

<nav>

    <div class="logo">FoodExpress</div>

    <div class="menu">
        <a href="callRestaurantServlet">Home</a>
        <a href="cart.jsp">Cart</a>
        <a href="#">Profile</a>
    </div>

</nav>


<div class="container">

<div class="card">

    <div class="tick">
        ✓
    </div>

    <h1>Order Confirmed!</h1>

    <p>
        Thank you for ordering with <strong>FoodExpress</strong>.
    </p>

    <p>
        Your delicious food is being prepared and will reach you shortly.
    </p>

    <div class="order-id">
        Order Placed Successfully 🎉
    </div>

    <div class="buttons">

        <a href="callRestaurantServlet" class="btn home">
            Back to Home
        </a>

        

    </div>

</div>

</div>


<footer>

<h3>FoodExpress</h3>

<p>Delicious food delivered to your doorstep.</p>

<p>© 2026 FoodExpress. All Rights Reserved.</p>

</footer>

</body>
</html>