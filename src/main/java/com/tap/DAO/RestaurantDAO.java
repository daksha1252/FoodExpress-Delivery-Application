package com.tap.DAO;

import java.util.List;
import com.tap.Model.Restaurant;

public interface RestaurantDAO {
	void addRestaurant(Restaurant r);
	Restaurant getRestaurant(int restaurantId);
	void updateRestaurant(Restaurant r);
	void deleteRestaurant(int restaurantId);
	List<Restaurant> getAllRestaurant();
	List<Restaurant> searchRestaurant(String keyword);
}
