package org.onlineshopping.services;

import java.util.List;

import org.onlineshopping.model.ProductModel;
import org.onlineshopping.model.UserModel;
import org.springframework.stereotype.Service;

@Service
public interface RegisterService 
{
	public boolean isAddNewRegister(UserModel userModel);
	List<UserModel> getAllUsers();
	public UserModel getUserByMailAndPassword(String email, String password);
	//public boolean isValidMail(String email);
		public String getRole(String email);
		//public boolean isResetPassword(String password ,String email);
		 public UserModel getUserById(int userId);
}
