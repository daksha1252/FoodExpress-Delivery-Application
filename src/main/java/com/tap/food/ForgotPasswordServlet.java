package com.tap.food;

import java.io.IOException;
import java.util.UUID;

import com.tap.DAOImp.UserDAOImp;
import com.tap.Model.User;
import com.tap.utility.EmailUtil;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callForgotPasswordServlet")
public class ForgotPasswordServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String email = req.getParameter("email");
		
		UserDAOImp udao = new UserDAOImp();
		User user = udao.getUserByEmail(email);
		
		HttpSession session = req.getSession();
		
		if(user == null) {
			
			req.setAttribute("error", "No account found with this email.");
			RequestDispatcher rd = req.getRequestDispatcher("forgotPassword.jsp");
            rd.forward(req,resp);
            
		} else {
			
			String token = UUID.randomUUID().toString();
			System.out.println(token);
			
			udao.updateResetToken(email, token);
			
			EmailUtil.sendMail(email,token);

	        req.setAttribute("msg", "Password reset link sent successfully. Check your inbox.");

	        RequestDispatcher rd = req.getRequestDispatcher("forgotPassword.jsp");
	        rd.forward(req,resp);
			
			
			
		}
	}

}
