package org.onlineshopping.repository;

import java.util.List;

import org.onlineshopping.model.UserModel;

public interface RegisterRepo 
{
	public boolean isAddNewRegister(UserModel userModel);
	public List<UserModel> getAllUsers();
	public UserModel getUserByMailAndPassword(String email, String password);
	//public boolean isValidMail(String email);
	public String getRole(String email);
	//public boolean isResetPassword(String password ,String email);
	 public UserModel getUserById(int userId);
}
