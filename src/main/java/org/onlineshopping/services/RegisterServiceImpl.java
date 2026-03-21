package org.onlineshopping.services;

import java.util.List;

import org.onlineshopping.model.UserModel;
import org.onlineshopping.repository.RegisterRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class RegisterServiceImpl implements RegisterService
{
	@Autowired
	RegisterRepo registerRepo;
	@Override
	public boolean isAddNewRegister(UserModel userModel) {
		
		return registerRepo.isAddNewRegister(userModel);
	}
	@Override
	public List<UserModel> getAllUsers() {
		return registerRepo.getAllUsers();
	}
	@Override
	public UserModel getUserByMailAndPassword(String email, String password) {
		// TODO Auto-generated method stub
		return registerRepo.getUserByMailAndPassword(email, password);
	}
	@Override
	public String getRole(String email) {
		// TODO Auto-generated method stub
		return registerRepo.getRole(email);
	}
	@Override
	public UserModel getUserById(int userId) {
		// TODO Auto-generated method stub
		return registerRepo.getUserById(userId);
	}

}
