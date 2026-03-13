package org.onlineshopping.services;

import org.onlineshopping.model.UserModel;
import org.springframework.stereotype.Service;

@Service
public interface RegisterService 
{
	public boolean isAddNewRegister(UserModel userModel);
}
