package org.onlineshopping.services;

import java.util.List;

import org.onlineshopping.model.CategoryModel;
import org.springframework.stereotype.Service;

@Service
public interface CategoryService 
{
	public boolean isAddCategory(CategoryModel catModel);
	public boolean isUpdateCategory(CategoryModel catModel);
	public boolean isDeleteCategory(int cid);
	CategoryModel getCategoryById(int cid);
	List<CategoryModel> getAllCategory();
	
}
