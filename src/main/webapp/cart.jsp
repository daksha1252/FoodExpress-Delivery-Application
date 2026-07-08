<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.tap.Model.Cart, com.tap.Model.CartItem"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodExpress | Cart</title>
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

/* NAVBAR */

nav{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:18px 70px;
    background:#fff;
    position:sticky;
    top:0;
    z-index:1000;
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

/* Heading */

.heading{
    width:80%;
    margin:35px auto;
    color:#333;
    font-size:40px;
}

/* Cart Container */

.cart-container{
    width:80%;
    margin:auto;
}

/* Cart Card */

.cart-card{
    width:100%;
    background:#fff;
    border-radius:15px;
    padding:25px 30px;
    margin-bottom:25px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 5px 15px rgba(0,0,0,.08);
}

.item-info{
    display:flex;
    flex-direction:column;
    gap:15px;
}

.item-info h3{
    font-size:30px;
    color:#333;
}

.item-info p{
    font-size:18px;
    color:#555;
}

/* Quantity */

.quantity{
    display:flex;
    align-items:center;
    gap:15px;
}

.quantity form{
    margin:0;
}

.quantity span{
    font-size:22px;
    font-weight:bold;
    width:25px;
    text-align:center;
}

.quantity-btn{
    width:38px;
    height:38px;
    border:none;
    border-radius:8px;
    background:#e23744;
    color:#fff;
    font-size:22px;
    cursor:pointer;
}

.quantity-btn:hover{
    background:#c91d2d;
}

/* Total Price */

.total-price{
    color:#e23744 !important;
    font-size:22px !important;
    font-weight:bold;
}

/* Remove Button */

.remove-btn{
    background:#555;
    color:#fff;
    border:none;
    padding:12px 22px;
    border-radius:8px;
    cursor:pointer;
    font-size:16px;
}

.remove-btn:hover{
    background:#e23744;
}

/* Summary */

.summary{
    width:80%;
    margin:35px auto;
    background:#fff;
    padding:25px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,.08);
}

.summary h2{
    margin-bottom:20px;
    color:#333;
}

.row{
    display:flex;
    justify-content:space-between;
    margin:15px 0;
    font-size:20px;
}

.row:last-child{
    color:#e23744;
    font-weight:bold;
    font-size:24px;
}

/* Buttons */

.buttons{
    width:80%;
    margin:30px auto;
    display:flex;
    justify-content:space-between;
}

.shop-btn,
.checkout-btn{
    text-decoration:none;
    background:#e23744;
    color:#fff;
    padding:15px 30px;
    border:none;
    border-radius:8px;
    font-size:17px;
    cursor:pointer;
}

.shop-btn:hover,
.checkout-btn:hover{
    background:#c91d2d;
}

/* Empty Cart */

.empty-cart{
    background:#fff;
    padding:70px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 5px 15px rgba(0,0,0,.08);
}

.empty-cart h2{
    margin-bottom:15px;
}

.empty-cart p{
    margin-bottom:20px;
}

/* Footer */

footer{
    background:#222;
    color:#fff;
    text-align:center;
    padding:30px;
    margin-top:50px;
}

footer h3{
    margin-bottom:10px;
}

footer p{
    margin:10px 0;
}
</style>
</head>
<body>

	<!-- NAVBAR -->

	<nav>

		<div class="logo">FoodExpress</div>

		<div class="menu">
			<a href="callRestaurantServlet">Home</a> <a href="callRestaurantServlet">Restaurants</a>
			<a href="cart.jsp">Cart</a> <a href="#">Profile</a>
		</div>

	</nav>

	<h1 class="heading">My Cart</h1>

	<div class="cart-container">

		<%
        Cart cart = (Cart)session.getAttribute("cart");
        Integer restaurantId = (Integer)session.getAttribute("restaurantId");

        if(cart!=null && !(cart.getItems().isEmpty())) {

            for(CartItem item : cart.getItems().values()) {
    %>

		<div class="cart-card">

    <div class="item-info">

        <h3><%=item.getName()%></h3>

        <p><strong>Price :</strong> ₹<%=item.getPrice()%></p>

        <div class="quantity">

            <!-- Minus Button -->
            <form action="callCartServlet" method="post">

                <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
                <input type="hidden" name="restaurantId" value="<%=item.getRestaurantId()%>">

                <% if(item.getQuantity()==1){ %>

                    <input type="hidden" name="action" value="delete">

                <% } else { %>

                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="quantity" value="<%=item.getQuantity()-1%>">

                <% } %>

                <button type="submit" class="quantity-btn">-</button>

            </form>

            <span><%=item.getQuantity()%></span>

            <!-- Plus Button -->
            <form action="callCartServlet" method="post">

                <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
                <input type="hidden" name="restaurantId" value="<%=item.getRestaurantId()%>">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="quantity" value="<%=item.getQuantity()+1%>">

                <button type="submit" class="quantity-btn">+</button>

            </form>

        </div>

        <p class="total-price">
            Total Price : ₹<%=item.getTotalPrice()%>
        </p>

        <!-- Remove Button -->

        <form action="callCartServlet" method="post">

            <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
            <input type="hidden" name="restaurantId" value="<%=item.getRestaurantId()%>">
            <input type="hidden" name="action" value="delete">

            <button type="submit" class="remove-btn">Remove</button>

        </form>

    </div>

</div>

		<%
            }
        }
        else{
    %>

		<div class="empty-cart">

			<h2>Your Cart is Empty</h2>

			<p>Add delicious food from your favourite restaurant.</p>

			<a href="callRestaurantServlet" class="shop-btn">
				Add More Items </a>

		</div>

		<%
        }
    %>

	</div>

	<%
        if(cart!=null && !(cart.getItems().isEmpty())){
    %>

	<div class="summary">

		<h2>Order Summary</h2>

		<div class="row">
			<span>Total Items</span> <span><%=cart.getItems().size()%></span>
		</div>

		<div class="row">
			<span>Grand Total</span> <span>₹<%=cart.getTotalPrice()%></span>
		</div>

	</div>

	<div class="buttons">

		<a href="menu?restaurantId=<%= restaurantId%>" class="shop-btn">
			Add More Items </a>

		<a class="checkout-btn" href="callCheckoutServlet">Proceed To Checkout</a>

	</div>

	<%
        }
    %>

	<footer>

		<h3>FoodExpress</h3>

		<br>

		<p>Delicious food delivered to your doorstep.</p>

		<br>

		<p>© 2026 FoodExpress. All Rights Reserved.</p>

	</footer>

</body>
</body>
</html>