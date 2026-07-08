package com.tap.Model;

import java.util.HashMap;
import java.util.Map;

public class Cart {
	int cartId;
	int userID;
	static Map<Integer, CartItem> items;
	
	public Cart() {
		items = new HashMap<>();
	}

	public int getCartId() {
		return cartId;
	}

	public int getUserID() {
		return userID;
	}

	public Map<Integer, CartItem> getItems() {
		return items;
	}
	
	public static void addItem(CartItem ci) {
		int menuId = ci.getMenuId();
		
		if(items.containsKey(menuId)) {
			CartItem existingCartItem = items.get(menuId);
			existingCartItem.setQuantity(existingCartItem.getQuantity() + 1);
		}
		else {
			items.put(menuId, ci);			
		}
	}
	
	public static void updateItem(int itemId, int quantity) {
		if(items.containsKey(itemId)) {
			if(quantity > 0) {
				CartItem existingCartItem = items.get(itemId);
				existingCartItem.setQuantity(quantity);
			}
			else {
				items.remove(itemId);
			}
		}
	}
	
	public static void deleteItem(int itemId) {
		items.remove(itemId);
	}
	
	public static double getTotalPrice() {
		
		double totalAmount = 0;
		for(CartItem item : items.values()) {
			totalAmount += item.getTotalPrice();
		}
		return totalAmount;
	}

	


}
