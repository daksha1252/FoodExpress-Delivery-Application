package com.tap.DAOImp;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.tap.DAO.OrderItemDAO;
import com.tap.Model.OrderItem;
import com.tap.utility.DBConnection;

public class OrderItemDAOImp implements OrderItemDAO{

	private Connection con = DBConnection.getConnection();

	private static final String INSERT_QUERY = "Insert into orderItem(orderId,menuId,quantity,price) values(?,?,?,?)";
	@Override
	public void addOrderItem(OrderItem item) {

		try {

			PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);

			pstmt.setInt(1, item.getOrderId());
			pstmt.setInt(2, item.getMenuId());
			pstmt.setInt(3, item.getQuantity());
			pstmt.setDouble(4, item.getPrice());

			pstmt.executeUpdate();

		}
		catch(Exception e) {

			e.printStackTrace();

		}

	}
}


