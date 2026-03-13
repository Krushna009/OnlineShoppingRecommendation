package org.onlineshopping.services;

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

}
