package com.tap.food;

import java.io.IOException;
import java.sql.Timestamp;

import com.tap.DAOImp.OrderDAOImp;
import com.tap.DAOImp.OrderItemDAOImp;
import com.tap.Model.Cart;
import com.tap.Model.CartItem;
import com.tap.Model.Order;
import com.tap.Model.OrderItem;
import com.tap.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		User user = (User)session.getAttribute("user");
		Cart cart = (Cart)session.getAttribute("cart");
		Integer restaurantId = (Integer)session.getAttribute("restaurantId");
		String paymentMode = req.getParameter("paymentMode");
		Double amount = (Double)session.getAttribute("grandTotal");
		
//		if(user == null) {
//			RequestDispatcher rd = req.getRequestDispatcher("login.html");
//			rd.forward(req, resp);
//		}
		
		
		if(user!=null && cart!=null && !(cart.getItems().isEmpty())) {
			Order order = new Order();
			order.setUserId(user.getUserId());
			order.setRestaurantId(restaurantId);
			order.setOrderDate(new Timestamp(System.currentTimeMillis()));
			order.setPaymentMode(paymentMode);
			order.setStatus("Completed");
			order.setTotalPrice(amount);
			
			OrderDAOImp odao = new OrderDAOImp();
			int orderId = odao.addOrder(order);			
			
			OrderItemDAOImp oidao = new OrderItemDAOImp();
			
			for(CartItem item : cart.getItems().values()) {

				OrderItem orderItem = new OrderItem();
				
				orderItem.setOrderId(orderId);
				orderItem.setMenuId(item.getMenuId());
				orderItem.setQuantity(item.getQuantity());
				orderItem.setPrice(item.getTotalPrice());
				
				oidao.addOrderItem(orderItem);
			}
			
			session.removeAttribute("cart");
			session.removeAttribute("restaurantId");
			session.removeAttribute("grandTotal");
			
			resp.sendRedirect("orderConfirmed.jsp");
			
		}
		else {
			resp.sendRedirect("cart.jsp");
		}
	}
}
