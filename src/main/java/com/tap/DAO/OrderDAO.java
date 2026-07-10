package com.tap.DAO;

import java.util.List;

import com.tap.Model.Order;
import com.tap.Model.User;

public interface OrderDAO {
	 int addOrder(Order order);
	 List<Order> getOrderByUserId(int userId);
}
