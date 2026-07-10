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

@WebServlet("/callRegistrationServlet")
public class RegistrationServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name = req.getParameter("username");
		String password = req.getParameter("password");
		String email = req.getParameter("email");
		String address = req.getParameter("address");
		String role = req.getParameter("role");

		String hashpw = BCrypt.hashpw(password, BCrypt.gensalt(8));

		User u = new User(name, hashpw, email, address, role);

		UserDAOImp udao = new UserDAOImp();
		User existingEmail = udao.getUserByEmail(email);
		if(existingEmail != null) {
			
			req.setAttribute("error", "An account with this email already exists.");
			RequestDispatcher rd = req.getRequestDispatcher("registration.jsp");
			rd.forward(req, resp);
			return;
			
		}
		
		int res = udao.addUser(u);

		if(res==1) {
			resp.sendRedirect("login.jsp");
		}
		else {
			resp.sendRedirect("registration.html");

		}

	}

}
