package org.onlineshopping.services;

import java.util.List;

import org.onlineshopping.model.ProductModel;
import org.onlineshopping.repository.ProductRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class ProductServicesImpl implements ProductServices
{
	@Autowired
	ProductRepo productRepo;
	@Override
	public boolean isAddProduct(ProductModel productModel)
	{
		return productRepo.isAddProduct(productModel);
	}
	@Override
	public boolean isUpdateProduct(ProductModel productModel) 
	{
		return productRepo.isUpdateProduct(productModel);
	}
	@Override
	public boolean isDeleteProduct(int pid) 
	{
		return productRepo.isDeleteProduct(pid);
	}
	@Override
	public ProductModel getProductById(int pid) 
	{
		return productRepo.getProductById(pid);
	}
	@Override
	public List<ProductModel> getAllProduct() 
	{
		return productRepo.getAllProduct();
	}
	@Override
	public List<ProductModel> getProductByCategory(String category) {
		// TODO Auto-generated method stub
		return productRepo.findAllCategory(category);
	}
	
}
