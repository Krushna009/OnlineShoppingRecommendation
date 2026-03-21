package org.onlineshopping.repository;

import java.util.List;

import org.onlineshopping.model.CategoryModel;
import org.onlineshopping.model.ProductModel;
import org.springframework.stereotype.Repository;

@Repository
public interface CategoryRepository 
{
	public boolean isAddCategory(CategoryModel catModel);
	public boolean isUpdateCategory(CategoryModel catModel);
	public boolean isDeleteCategory(int cid);
	CategoryModel getCategoryById(int cid);
	List<CategoryModel> getAllCategory();
	List<CategoryModel> findAllCategory();
}
