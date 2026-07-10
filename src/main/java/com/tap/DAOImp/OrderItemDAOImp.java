package com.tap.DAOImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderItemDAO;
import com.tap.Model.OrderItem;
import com.tap.utility.DBConnection;

public class OrderItemDAOImp implements OrderItemDAO{

	private Connection con = DBConnection.getConnection();

	private static final String INSERT_QUERY = "Insert into orderItem(orderId,menuId,quantity,price) values(?,?,?,?)";
	private static final String GET_ORDERITEMS = "SELECT * FROM orderItem WHERE orderId = ?";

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

	@Override
	public List<OrderItem> getOrderItemsByOrderId(int orderId) {

		List<OrderItem> list = new ArrayList<>();

		try {

			PreparedStatement pstmt = con.prepareStatement(GET_ORDERITEMS);
			pstmt.setInt(1, orderId);

			ResultSet rs = pstmt.executeQuery();

			while(rs.next()) {

				OrderItem item = new OrderItem();

				item.setOrderItemId(rs.getInt("orderItemId"));
				item.setOrderId(rs.getInt("orderId"));
				item.setMenuId(rs.getInt("menuId"));
				item.setQuantity(rs.getInt("quantity"));
				item.setPrice(rs.getDouble("price"));

				list.add(item);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}
}


