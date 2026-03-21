package org.onlineshopping.repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.onlineshopping.model.CategoryModel;
import org.onlineshopping.model.ProductModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

@Repository("CategoryRepository")
public class CategoryRepositorympl implements CategoryRepository
{
	@Autowired
	JdbcTemplate jdbcTemplate;
	@Override
	public boolean isAddCategory(CategoryModel catModel) {
		int value = jdbcTemplate.update("insert into category (cate_name) values(?)",
				new Object[] {
						catModel.getName()
				});
		return value>0?true:false;
	}
	@Override
	public boolean isUpdateCategory(CategoryModel catModel) {
		
		return false;
	}
	@Override
	public boolean isDeleteCategory(int cid) {
		// TODO Auto-generated method stub
		return false;
	}
	@Override
	public CategoryModel getCategoryById(int cid) {
		// TODO Auto-generated method stub
		return null;
	}
	@Override
	public List<CategoryModel> getAllCategory() 
	{
		String sql = "select *from category";
        return jdbcTemplate.query(sql, new RowMapper<CategoryModel>() {
            @Override
            public CategoryModel mapRow(ResultSet rs, int rowNum) throws SQLException 
            {
            	CategoryModel cat = new CategoryModel();
            	cat.setCategoryId(rs.getInt("category_id"));
                cat.setName(rs.getString("cate_name"));
              
                return cat;
            }
        });
	}
	@Override
	public List<CategoryModel> findAllCategory() 
	{
		 String sql = "select *from category";
	     return jdbcTemplate.query(sql, new  RowMapper<CategoryModel>()
	        {
	    	 	@Override
				public CategoryModel mapRow(ResultSet rs, int rowNum) throws SQLException 
	    	 	{
	    	 		CategoryModel cat = new CategoryModel();
	            	cat.setCategoryId(rs.getInt("category_id"));
	                cat.setName(rs.getString("cate_name"));
	              
	                return cat;
				}
	        	
	        });
	}

}
