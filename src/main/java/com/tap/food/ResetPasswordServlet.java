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

@WebServlet("/resetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String token = req.getParameter("token");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        req.setAttribute("token", token);

        if(!password.equals(confirmPassword)) {

            req.setAttribute("error", "Passwords do not match.");

            RequestDispatcher rd = req.getRequestDispatcher("resetPassword.jsp");

            rd.forward(req, resp);
            return;

        }
        UserDAOImp udao = new UserDAOImp();

        User user = udao.getUserByToken(token);

        if(user == null) {

            req.setAttribute("error", "Invalid or expired reset link.");

            RequestDispatcher rd = req.getRequestDispatcher("resetPassword.jsp");

            rd.forward(req, resp);
            return;

        }
        
        String hashpw = BCrypt.hashpw(password, BCrypt.gensalt(8));
        int i = udao.updatePassword(token, hashpw);
        
        if(i == 1) {

            req.setAttribute("success", "Password changed successfully. Please Login.");

            RequestDispatcher rd = req.getRequestDispatcher("login.jsp");

            rd.forward(req, resp);
            return;

        }
        else {

            req.setAttribute("error", "Unable to reset password.");
            req.setAttribute("token", token);

            RequestDispatcher rd = req.getRequestDispatcher("resetPassword.jsp");

            rd.forward(req, resp);
            return;
        
        }

	}
}
