package org.onlineshopping.repository;

import java.util.List;

import org.onlineshopping.model.ProductModel;
import org.springframework.stereotype.Repository;

@Repository
public interface ProductRepo 
{
	public boolean isAddProduct(ProductModel productModel);
	public boolean isUpdateProduct(ProductModel productModel);
	public boolean isDeleteProduct(int pid);
	ProductModel getProductById(int pid);
	List<ProductModel> getAllProduct();
	List<ProductModel> findAllCategory(String category);
}
