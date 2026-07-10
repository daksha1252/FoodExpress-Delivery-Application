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

@WebServlet("/callChangePasswordServlet")
public class ChangePasswordServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		User user = (User)session.getAttribute("user");

		String currentPassword = req.getParameter("currentPassword");
		String newPassword = req.getParameter("newPassword");
		String confirmPassword = req.getParameter("confirmPassword");

		if(!(newPassword.equals(confirmPassword))) {

			req.setAttribute("error", "New Password and Confirm Password do not match.");
			RequestDispatcher rd = req.getRequestDispatcher("changePassword.jsp");
			rd.forward(req, resp);
			return;

		}
		if(!(BCrypt.checkpw(currentPassword, user.getPassword()))) {

			req.setAttribute("error", "Current Password is incorrect.");
			RequestDispatcher rd = req.getRequestDispatcher("changePassword.jsp");
			rd.forward(req, resp);
			return;

		}

		String hashpw = BCrypt.hashpw(newPassword, BCrypt.gensalt(8));

		UserDAOImp udao = new UserDAOImp();
		int res = udao.updatePasswordByChanging(hashpw, user.getUserId());
		if(res == 1) {
			
			session.invalidate();
			
			user.setPassword(hashpw);
			HttpSession session2 = req.getSession();
			session2.setAttribute("user",user);
			req.setAttribute("success", "Password changed successfully. Please login again with your new password.");
			resp.sendRedirect("login.jsp");
			return;

		}
		else{

			req.setAttribute("error", "Unable to update password.");

		}
		
		RequestDispatcher rd = req.getRequestDispatcher("changePassword.jsp");
		rd.forward(req,resp);

	}
}

