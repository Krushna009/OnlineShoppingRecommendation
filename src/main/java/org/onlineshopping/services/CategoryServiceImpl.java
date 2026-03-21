package org.onlineshopping.services;

import java.util.List;

import org.onlineshopping.model.CategoryModel;
import org.onlineshopping.repository.CategoryRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service("CategoryService")
public class CategoryServiceImpl implements CategoryService
{
	@Autowired
	CategoryRepository catRepo;
	@Override
	public boolean isAddCategory(CategoryModel catModel) {
		// TODO Auto-generated method stub
		return catRepo.isAddCategory(catModel);
	}
	@Override
	public boolean isUpdateCategory(CategoryModel catModel) {
		// TODO Auto-generated method stub
		return catRepo.isUpdateCategory(catModel);
	}
	@Override
	public boolean isDeleteCategory(int cid) {
		// TODO Auto-generated method stub
		return catRepo.isDeleteCategory(cid);
	}
	@Override
	public CategoryModel getCategoryById(int cid) {
		// TODO Auto-generated method stub
		return catRepo.getCategoryById(cid);
	}
	@Override
	public List<CategoryModel> getAllCategory() {
		// TODO Auto-generated method stub
		return catRepo.findAllCategory();
	}

}
