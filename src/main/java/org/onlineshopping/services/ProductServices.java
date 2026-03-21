package org.onlineshopping.services;

import java.util.List;
import org.onlineshopping.model.ProductModel;
import org.springframework.stereotype.Service;

@Service
public interface ProductServices 
{
	public boolean isAddProduct(ProductModel productModel);
	public boolean isUpdateProduct(ProductModel productModel);
	public boolean isDeleteProduct(int pid);
	ProductModel getProductById(int pid);
	List<ProductModel> getAllProduct();
	List<ProductModel> getProductByCategory(String category);
}	
