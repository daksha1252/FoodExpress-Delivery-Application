package com.tap.food;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImp.OrderDAOImp;
import com.tap.DAOImp.OrderItemDAOImp;
import com.tap.Model.Order;
import com.tap.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);

		if(session == null) {
		    resp.sendRedirect("login.jsp");
		    return;
		}

		User user = (User) session.getAttribute("user");

		if(user == null) {
			
		    session.setAttribute("redirectAfterLogin", "OrderServlet");
		    resp.sendRedirect("login.jsp");
		    return;
		    
		}

		OrderDAOImp dao = new OrderDAOImp();
		List<Order> orders = dao.getOrderByUserId(user.getUserId());

		req.setAttribute("orders", orders);
		

		RequestDispatcher rd = req.getRequestDispatcher("orders.jsp");
		rd.forward(req, resp);

	}
}
