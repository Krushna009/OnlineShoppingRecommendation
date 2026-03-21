package org.onlineshopping.repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.onlineshopping.model.CategoryModel;
import org.onlineshopping.model.ContactUsModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

@Repository("ContactRepo")
public class ContactRepoImpl implements ContactRepo
{
	@Autowired
	JdbcTemplate jdbcTemplate;
	@Override
	public boolean isAddContactInfo(ContactUsModel contactModel) {
		int value = jdbcTemplate.update(" insert into contactus (name,email,description) values(?,?,?)",
				 new Object[] { 
						contactModel.getName(),
						contactModel.getEmail(),
						contactModel.getDescription()
				});
		return value>0?true:false;
	}
	@Override
	public List<ContactUsModel> getAllContacts() {
		String sql = "select *from contactus";
        return jdbcTemplate.query(sql, new RowMapper<ContactUsModel>() {
            @Override
            public ContactUsModel mapRow(ResultSet rs, int rowNum) throws SQLException 
            {
            	ContactUsModel cum = new ContactUsModel();
            	cum.setCid(rs.getInt("cid"));
            	cum.setName(rs.getString("name"));
            	cum.setEmail(rs.getString("email"));
            	cum.setDescription(rs.getString("description"));
                return cum;
            }
        }); 
	}

}
