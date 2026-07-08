package com.tap.DAOImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import com.tap.DAO.OrderDAO;
import com.tap.Model.Order;
import com.tap.utility.DBConnection;

public class OrderDAOImp implements OrderDAO{

	private static final String INSERT_QUERY = "Insert into orders(userId,restaurantId,paymentMode,status,totalPrice) values(?,?,?,?,?)";
	Connection con = DBConnection.getConnection();

	@Override
	public int addOrder(Order order) {
		int orderId = 0;
		try {

			PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY, Statement.RETURN_GENERATED_KEYS);

			pstmt.setInt(1, order.getUserId());
			pstmt.setInt(2, order.getRestaurantId());
			pstmt.setString(3, order.getPaymentMode());
			pstmt.setString(4, order.getStatus());
			pstmt.setDouble(5, order.getTotalPrice());
			
			pstmt.executeUpdate();

			ResultSet res = pstmt.getGeneratedKeys();

			if(res.next()) {

				orderId = res.getInt(1);

			}

		}
		catch(Exception e) {

			e.printStackTrace();

		}

		return orderId;

	}

}
