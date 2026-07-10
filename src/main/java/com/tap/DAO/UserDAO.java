package com.tap.DAO;

import java.util.List;

import com.tap.Model.User;

public interface UserDAO {
	int addUser(User user);
	User getUser(int userId);
	User getUserByEmail(String email);
	void updateUser(User user);
	void deleteUser(int userId);
	void updateResetToken(String email, String token);
	User getUserByToken(String token);
	int updatePassword(String token, String password);
	int updatePasswordByChanging(String password, int userId);
	List<User> getAllUser();
}
