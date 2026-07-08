package com.tap.Model;

import java.sql.Timestamp;

public class Order {
	 	private int orderId;
	    private int userId;
	    private int restaurantId;
	    private Timestamp orderDate;
	    private String paymentMode;
	    private String status;
	    private double totalPrice;

	    public Order() {

	    }

	    public Order(int userId, int restaurantId, String paymentMode,
	            String status, double totalPrice) {

	        this.userId = userId;
	        this.restaurantId = restaurantId;
	        this.paymentMode = paymentMode;
	        this.status = status;
	        this.totalPrice = totalPrice;
	    }

		public Order(int orderId, int userId, int restaurantId, Timestamp orderDate, String paymentMode, String status,
				double totalPrice) {
			super();
			this.orderId = orderId;
			this.userId = userId;
			this.restaurantId = restaurantId;
			this.orderDate = orderDate;
			this.paymentMode = paymentMode;
			this.status = status;
			this.totalPrice = totalPrice;
		}

		public int getOrderId() {
			return orderId;
		}

		public void setOrderId(int orderId) {
			this.orderId = orderId;
		}

		public int getUserId() {
			return userId;
		}

		public void setUserId(int userId) {
			this.userId = userId;
		}

		public int getRestaurantId() {
			return restaurantId;
		}

		public void setRestaurantId(int restaurantId) {
			this.restaurantId = restaurantId;
		}

		public Timestamp getOrderDate() {
			return orderDate;
		}

		public void setOrderDate(Timestamp orderDate) {
			this.orderDate = orderDate;
		}

		public String getPaymentMode() {
			return paymentMode;
		}

		public void setPaymentMode(String paymentMode) {
			this.paymentMode = paymentMode;
		}

		public String getStatus() {
			return status;
		}

		public void setStatus(String status) {
			this.status = status;
		}

		public double getTotalPrice() {
			return totalPrice;
		}

		public void setTotalPrice(double totalPrice) {
			this.totalPrice = totalPrice;
		}

		@Override
		public String toString() {
			return "Order [orderId=" + orderId + ", userId=" + userId + ", restaurantId=" + restaurantId
					+ ", orderDate=" + orderDate + ", paymentMode=" + paymentMode + ", status=" + status
					+ ", totalPrice=" + totalPrice + "]";
		}
	    
	    
}
