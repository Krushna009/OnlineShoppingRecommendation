package org.onlineshopping.repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import org.onlineshopping.model.ProductModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

@Repository("ProductRepo")
public class ProductRepoImpl implements ProductRepo
{
	
	@Autowired
	JdbcTemplate jdbcTemplate;
	@Override
	public boolean isAddProduct(ProductModel productModel) 
	{
		int value = jdbcTemplate.update("insert into product (product_name,category,price,description,image,stock) values(?,?,?,?,?,?)",
		new Object[] {
				productModel.getName(),
				productModel.getCategory(),
				productModel.getPrice(),
				productModel.getDescription(),
				productModel.getImage(),
				productModel.getStock()
	
		});
		return value>0?true:false;
	}
	@Override
	public boolean isUpdateProduct(ProductModel productModel) 
	{
		int value = jdbcTemplate.update("update product set product_name=?,category=?,price=?,description=?,stock=? where product_id=?",
				new Object[] {
						productModel.getName(),
						productModel.getCategory(),
						productModel.getPrice(),
						productModel.getDescription(),
						productModel.getStock(),
						productModel.getProductId()
				});
				return value>0?true:false;
	}
	@Override
	public boolean isDeleteProduct(int pid) 
	{
		  String sql = "delete from product where product_id=?";
	        int result = jdbcTemplate.update(sql, pid);
	        return result > 0;
	}
	@Override
	public ProductModel getProductById(int pid) 
	{
		 String sql = "select *from product where product_id=?";
	        return jdbcTemplate.queryForObject(sql, new Object[]{pid}, new RowMapper<ProductModel>() 
	        {
				@Override
				public ProductModel mapRow(ResultSet rs, int rowNum) throws SQLException 
				{
					ProductModel p = new ProductModel();
	                p.setProductId(rs.getInt("product_id"));
	                p.setName(rs.getString("name"));
	                p.setDescription(rs.getString("description"));
	                p.setPrice(rs.getDouble("price"));
	                p.setStock(rs.getInt("stock"));
	                return p;
				}
	        });
	}
	@Override
	public List<ProductModel> getAllProduct() 
	{
		 String sql = "select *from product";
	        return jdbcTemplate.query(sql, new RowMapper<ProductModel>() {
	            @Override
	            public ProductModel mapRow(ResultSet rs, int rowNum) throws SQLException 
	            {
	            	ProductModel p = new ProductModel();
	                p.setProductId(rs.getInt("product_id"));
	                p.setName(rs.getString("product_name"));
	                p.setCategory(rs.getString("category"));
	                p.setDescription(rs.getString("description"));
	                p.setPrice(rs.getDouble("price"));
	                p.setImage(rs.getString("image"));
	                p.setStock(rs.getInt("stock"));
	                return p;
	            }
	        });
	}
	@Override
	public List<ProductModel> findAllCategory(String category) 
	{
		String sql = "select *from product where category = ?";
        return jdbcTemplate.query(sql, new Object[]{category}, new RowMapper<ProductModel>()
        {

			@Override
			public ProductModel mapRow(ResultSet rs, int rowNum) throws SQLException 
			{
				ProductModel prd = new ProductModel();	
				prd.setProductId(rs.getInt("product_id"));
                prd.setName(rs.getString("product_name"));
                prd.setCategory(rs.getString("category"));
                prd.setDescription(rs.getString("description"));
                prd.setPrice(rs.getDouble("price"));
                prd.setImage(rs.getString("image"));
                prd.setStock(rs.getInt("stock"));
				return prd;
			}
        	
        });
	
	}
}
