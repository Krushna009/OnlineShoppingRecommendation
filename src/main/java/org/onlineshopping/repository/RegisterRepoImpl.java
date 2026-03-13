package org.onlineshopping.repository;

import org.onlineshopping.model.UserModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository("RegisterRepo")
public class RegisterRepoImpl  implements RegisterRepo
{

	@Autowired
	JdbcTemplate jdbcTemplate;
	@Override
	public boolean isAddNewRegister(UserModel userModel) {
		int value = jdbcTemplate.update("insert into user (name,email,password,mobile,address) values(?,?,?,?,?)",
				new Object[] {userModel.getName(),
						userModel.getEmail(),
						userModel.getPassword(),
						userModel.getContact(),
						userModel.getAddress(),
						});
		
		return value>0?true:false;
		
	}

}
