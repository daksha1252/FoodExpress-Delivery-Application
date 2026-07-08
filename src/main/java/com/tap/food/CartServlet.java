package com.tap.food;

import java.io.IOException;

import com.tap.DAOImp.MenuDAOImp;
import com.tap.Model.Cart;
import com.tap.Model.CartItem;
import com.tap.Model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callCartServlet")
public class CartServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		Cart cart = (Cart)session.getAttribute("cart");
		
		Integer restaurantId = (Integer)session.getAttribute("restaurantId");

		int newRestaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		if(cart == null || restaurantId==null || restaurantId != newRestaurantId) {

			cart = new Cart();
			session.setAttribute("cart", cart);
			session.setAttribute("restaurantId", newRestaurantId);

		}

		String action = req.getParameter("action");

		if(action.equals("add")) {
			addItemToCart(req, cart);
		}
		else if(action.equals("update")) {
			updateItemToCart(req, cart);
		}
		else {
			deleteItemFromCart(req, cart);
		}
		
		resp.sendRedirect("cart.jsp");
	}

	private void addItemToCart(HttpServletRequest req, Cart cart) {
		
		int menuId = Integer.parseInt(req.getParameter("menuId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));

		MenuDAOImp mdao = new MenuDAOImp();
		Menu menu = mdao.getMenu(menuId);

		CartItem ci = new CartItem(menuId, menu.getRestaurantId(), menu.getItemName(), menu.getPrice(), quantity);
		Cart.addItem(ci);
	}

	private void updateItemToCart(HttpServletRequest req, Cart cart) {
		int menuId = Integer.parseInt(req.getParameter("menuId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));
		
		Cart.updateItem(menuId, quantity);
	}

	private void deleteItemFromCart(HttpServletRequest req, Cart cart) {
		int menuId = Integer.parseInt(req.getParameter("menuId"));
		Cart.deleteItem(menuId);
	}

	

}
