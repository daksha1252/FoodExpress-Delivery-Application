package com.tap.food;

import java.io.IOException;

import java.util.ArrayList;
import java.util.List;

import com.tap.DAOImp.RestaurantDAOImp;
import com.tap.Model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/callRestaurantServlet")
public class RestaurantServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		RestaurantDAOImp rdao = new RestaurantDAOImp();
		
		String keyword = req.getParameter("search");

		List<Restaurant> list;

		if(keyword != null && !keyword.trim().isEmpty()) {

		    list = rdao.searchRestaurant(keyword);

		}
		else {

		    list = rdao.getAllRestaurant();

		}

		req.setAttribute("allRestaurant", list);

		RequestDispatcher rd = req.getRequestDispatcher("restaurant.jsp");

		rd.forward(req, resp);		
		
	}
}
