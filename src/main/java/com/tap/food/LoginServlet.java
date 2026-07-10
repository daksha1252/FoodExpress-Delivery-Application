package com.tap.food;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.DAOImp.UserDAOImp;
import com.tap.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callLoginServlet")
public class LoginServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		
		HttpSession session = req.getSession();
		String redirectPage = (String)session.getAttribute("redirectPage");
		String redirectAfterLogin = (String)session.getAttribute("redirectAfterLogin");
		
		UserDAOImp udao = new UserDAOImp();
		User u = udao.getUserByEmail(email);
		
		if(u!=null && BCrypt.checkpw(password, u.getPassword())) {
			
			session.setAttribute("user", u);
			if(redirectAfterLogin != null) {
				
				session.removeAttribute("redirectAfterLogin");
				resp.sendRedirect(redirectAfterLogin);
			}
			
			else {
				resp.sendRedirect("callRestaurantServlet");				
			}
		}
		else {
			req.setAttribute("loginError", "The emailId or password provided is incorrect. Please try again.");
			RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
		    rd.forward(req, resp);
			
		}
		
	}
}
