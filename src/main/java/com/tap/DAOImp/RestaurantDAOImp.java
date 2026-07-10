package com.tap.DAOImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.Model.Menu;
import com.tap.Model.Restaurant;
import com.tap.utility.DBConnection;

public class RestaurantDAOImp implements RestaurantDAO {
	
	Connection con = DBConnection.getConnection();
	private final String INSERT_QUERY = "Insert into restaurant(name, cuisineType, deliveryTime, address, adminUserId, rating, isActive, imagePath) values(?,?,?,?,?,?,?,?)";
	private final String SELECT_QUERY = "Select * from restaurant where restaurantId = ?";
	private final String UPDATE_QUERY = "Update restaurant set name = ?, cuisineType = ?, deliveryTime = ?, address = ?, adminUserId = ?, rating = ?, isActive = ?, imagePath = ? where restaurantId = ?";
	private final String DELETE_QUERY = "Delete from restaurant where restaurantId = ?";
	private final String SELECT_ALL_USER = "Select * from restaurant";
	private static final String SEARCH_QUERY = "SELECT * FROM restaurant WHERE name LIKE ? OR cuisineType LIKE ?";
	
	@Override
	public void addRestaurant(Restaurant r) {
		try {
			PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);
			pstmt.setString(1, r.getName());
			pstmt.setString(2, r.getCuisineType());
			pstmt.setInt(3, r.getDeliveryTime());
			pstmt.setString(4, r.getAddress());
			pstmt.setInt(5, r.getAdminUserId());
			pstmt.setDouble(6, r.getRating());
			pstmt.setBoolean(7, r.isActive());
			pstmt.setString(8, r.getImagePath());
			
			int i = pstmt.executeUpdate();
			System.out.println(i+ " rows affected");
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public Restaurant getRestaurant(int restaurantId) {
		Restaurant r = null;
		try {
			PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1, restaurantId);
			ResultSet res = pstmt.executeQuery();
			while(res.next()) {
				int id = res.getInt("restaurantId");
				String name = res.getString("name");
				String cuisineType = res.getString("cuisineType");
				int deliveryTime = res.getInt("deliveryTime");
				String address = res.getString("address");
				int adminUserId = res.getInt("adminUserId");
				double rating = res.getDouble("rating");
				boolean isActive = res.getBoolean("isActive");
			    String imagePath = res.getString("imagePath");
			    
			    r = new Restaurant(id, name, cuisineType, deliveryTime, address, adminUserId, rating, isActive, imagePath);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return r;
	}

	@Override
	public void updateRestaurant(Restaurant r) {
		try {
			PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);
			pstmt.setString(1, r.getName());
			pstmt.setString(2, r.getCuisineType());
			pstmt.setInt(3, r.getDeliveryTime());
			pstmt.setString(4, r.getAddress());
			pstmt.setInt(5, r.getAdminUserId());
			pstmt.setDouble(6, r.getRating());
			pstmt.setBoolean(7, r.isActive());
			pstmt.setString(8, r.getImagePath());
			
			int i = pstmt.executeUpdate();
			System.out.println(i+" rows affected");
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteRestaurant(int restaurantId) {
		try {
			PreparedStatement pstmt = con.prepareStatement(DELETE_QUERY);
			pstmt.setInt(1, restaurantId);
			int i = pstmt.executeUpdate();
			System.out.println(i+" rows affected");
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<Restaurant> getAllRestaurant() {
		Restaurant r = new Restaurant();
		ArrayList<Restaurant> list = new ArrayList<>();
		try {
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(SELECT_ALL_USER);
			while(res.next()) {
				int id = res.getInt("restaurantId");
				String name = res.getString("name");
				String cuisineType = res.getString("cuisineType");
				int deliveryTime = res.getInt("deliveryTime");
				String address = res.getString("address");
				int adminUserId = res.getInt("adminUserId");
				double rating = res.getDouble("rating");
				boolean isActive = res.getBoolean("isActive");
			    String imagePath = res.getString("imagePath");
			    
			    r = new Restaurant(id, name, cuisineType, deliveryTime, address, adminUserId, rating, isActive, imagePath);
			    list.add(r);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
		
	}
	
	@Override
	public List<Restaurant> searchRestaurant(String keyword) {

	    List<Restaurant> restaurants = new ArrayList<>();

	    try {

	        PreparedStatement pstmt = con.prepareStatement(SEARCH_QUERY);

	        pstmt.setString(1, "%" + keyword + "%");
	        pstmt.setString(2, "%" + keyword + "%");

	        ResultSet res = pstmt.executeQuery();

	        while(res.next()) {

	            Restaurant r = new Restaurant();

	            r.setRestaurantId(res.getInt("restaurantId"));
	            r.setName(res.getString("name"));
	            r.setCuisineType(res.getString("cuisineType"));
	            r.setAddress(res.getString("address"));
	            r.setRating(res.getDouble("rating"));
	            r.setDeliveryTime(res.getInt("deliveryTime"));
	            r.setImagePath(res.getString("imagePath"));

	            restaurants.add(r);
	        }

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return restaurants;
	}

}
