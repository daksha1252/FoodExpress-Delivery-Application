package com.tap.DAOImp;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.UserDAO;
import com.tap.Model.User;
import com.tap.utility.DBConnection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.tap.DAO.UserDAO;
import com.tap.utility.DBConnection;

public class UserDAOImp implements UserDAO{
	private static final String INSERT_QUERY = "INSERT INTO user (userName, password, email, address, role, createdDate, lastLoginDate) VALUES (?,?,?,?,?,?,?)";
	private static final String SELECT_QUERY = "SELECT * FROM user WHERE userId = ?";
	private static final String UPDATE_QUERY = "UPDATE user SET userName = ?, password = ?, email = ?, address = ?, lastLoginDate = ? WHERE userId = ?";
	private static final String DELETE_QUERY = "DELETE FROM user WHERE userId = ?";
	private static final String SELECT_ALL_QUERY = "SELECT * FROM user";
	private static final String SELECT_USER_QUERY = "SELECT * FROM user where email = ?";
	private static final String UPDATE_USER_TOKEN = "UPDATE user SET resetToken = ? WHERE email = ?";
	private static final String SELECT_TOKEN_QUERY = "SELECT * FROM user WHERE resetToken = ?";
	private static final String UPDATE_PASSWORD_QUERY = "UPDATE user SET password=?, resetToken=NULL WHERE resetToken=?";
	private static final String UPDATE_PASSWORD_BYCHANGING = "UPDATE user SET password=? WHERE userId = ? ";
	
	Connection con = DBConnection.getConnection();
	@Override
	public int addUser(User user) {
		try {
			PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);
			pstmt.setString(1, user.getUserName());
			pstmt.setString(2, user.getPassword());
			pstmt.setString(3, user.getEmailId());
			pstmt.setString(4, user.getAddress());
			pstmt.setString(5, user.getRole());
			pstmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
			pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));

			int i = pstmt.executeUpdate();
			System.out.println(i+" row affected");
			return i;

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return -1;
	}

	@Override
	public User getUser(int userId) {
		User u = null;
		try {
			PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1, userId);
			ResultSet res = pstmt.executeQuery();
			while(res.next()) {
				int id = res.getInt("userId");
				String name = res.getString("userName");
				String pwd = res.getString("password");
				String email = res.getString("email");
				String address = res.getString("address");
				String role = res.getString("role");
				Timestamp createdDate = res.getTimestamp("createdDate");
				Timestamp lastLoginDate = res.getTimestamp("lastLoginDate");

				u = new User(id, name, pwd, email, address, role, createdDate, lastLoginDate);

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return u;

	}
	public User getUserByEmail(String email) {
		User u = null;
		try {
			PreparedStatement pstmt = con.prepareStatement(SELECT_USER_QUERY);
			pstmt.setString(1, email);
			ResultSet res = pstmt.executeQuery();
			while(res.next()) {
				int userId = res.getInt("userId");
				String name = res.getString("userName");
				String pwd = res.getString("password");
				String emailId = res.getString("email");
				String address = res.getString("address");
				String role = res.getString("role");
				u = new User(name, pwd, emailId, address, role);
				u.setUserId(userId);
			}
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return u;
	}

	@Override
	public void updateUser(User user) {
		try {
			PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);
			pstmt.setInt(6, user.getUserId());
			pstmt.setString(1, user.getUserName());
			pstmt.setString(2, user.getPassword());
			pstmt.setString(3, user.getEmailId());
			pstmt.setString(4, user.getAddress());
			pstmt.setTimestamp(5, new Timestamp(System.currentTimeMillis()));

			int i = pstmt.executeUpdate();
			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteUser(int userId) {
		try {
			
			PreparedStatement pstmt = con.prepareStatement(DELETE_QUERY);
			pstmt.setInt(1, userId);
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<User> getAllUser() {
//		User u = null;
		List<User> list = new ArrayList<>();
		try {
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(SELECT_ALL_QUERY);
			while(res.next()) {
				int id = res.getInt("userId");
				String name = res.getString("userName");
				String pwd = res.getString("password");
				String email = res.getString("email");
				String address = res.getString("address");
				String role = res.getString("role");
				Timestamp createdDate = res.getTimestamp("createdDate");
				Timestamp lastLoginDate = res.getTimestamp("lastLoginDate");

				User u = new User(id, name, pwd, email, address, role, createdDate, lastLoginDate);
				list.add(u);

			}
		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public void updateResetToken(String email, String token) {
		
		try {
			PreparedStatement pstmt = con.prepareStatement(UPDATE_USER_TOKEN);
			
			pstmt.setString(1, token);
			pstmt.setString(2, email);
			
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public User getUserByToken(String token) {
		User u = null;
		try {
			PreparedStatement pstmt = con.prepareStatement(SELECT_TOKEN_QUERY);
			pstmt.setString(1, token);
			ResultSet res = pstmt.executeQuery();
			while(res.next()) {
				int userId = res.getInt("userId");
				String name = res.getString("userName");
				String pwd = res.getString("password");
				String emailId = res.getString("email");
				String address = res.getString("address");
				String role = res.getString("role");
				u = new User(name, pwd, emailId, address, role);
				u.setUserId(userId);
			}
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return u;
	}

	@Override
	public int updatePassword(String token, String password) {
		
		int i = 0;

	    try {

	        PreparedStatement pstmt = con.prepareStatement(UPDATE_PASSWORD_QUERY);

	        pstmt.setString(1,password);
	        pstmt.setString(2,token);

	        i = pstmt.executeUpdate();

	    }
	    catch(Exception e) {
	        e.printStackTrace();
	    }

	    return i;
	}

	@Override
	public int updatePasswordByChanging(String password, int userId) {
		int i=0;
		try {
			PreparedStatement pstmt = con.prepareStatement(UPDATE_PASSWORD_BYCHANGING);
			pstmt.setString(1, password);
			pstmt.setInt(2, userId);
			i = pstmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return i;
	}
}
