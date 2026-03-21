package org.onlineshopping.repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.onlineshopping.model.ProductModel;
import org.onlineshopping.model.UserModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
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
	
	@Override
	public List<UserModel> getAllUsers() {
		String sql = "SELECT * FROM user";
        return jdbcTemplate.query(sql, new RowMapper<UserModel>() {
            @Override
            public UserModel mapRow(ResultSet rs, int rowNum) throws SQLException 
            {
            	UserModel um = new UserModel();
                um.setUserid(rs.getInt("user_id"));
                um.setName(rs.getString("name"));
                um.setEmail(rs.getString("email"));
                um.setPassword(rs.getString("password"));
                um.setContact(rs.getString("mobile"));
                um.setAddress(rs.getString("address"));
                
                return um;
            }
        });
	}

	@Override
	public UserModel getUserByMailAndPassword(String email, String password) {
		List<UserModel> list = jdbcTemplate.query(
		        "select user_id, name, email, password, mobile,address FROM user where email = ? AND password = ?",
		        new Object[]{email, password},
		        (rs, rowNum) -> {

		            UserModel um = new UserModel();

		            um.setUserid(rs.getInt("user_id"));
	                um.setName(rs.getString("name"));
	                um.setEmail(rs.getString("email"));
	                um.setPassword(rs.getString("password"));
	                um.setContact(rs.getString("mobile"));
	                um.setAddress(rs.getString("address"));
	                
		            return um;
		        }
		    );

		    return list.isEmpty() ? null : list.get(0);
		}

	@Override
	public String getRole(String email) {
		  String sql = "SELECT role from user WHERE email = ?";

		    String role = jdbcTemplate.queryForObject(
		            sql,
		            new Object[]{email},
		            String.class
		    );

		    return role;
	}

	@Override
	public UserModel getUserById(int userId) {
		// TODO Auto-generated method stub
		return null;
	}
	}


