package org.onlineshopping.controller;

import java.util.List;
import java.util.Map;

import org.onlineshopping.model.CategoryModel;
import org.onlineshopping.model.ContactUsModel;
import org.onlineshopping.model.ProductModel;
import org.onlineshopping.model.UserModel;
import org.onlineshopping.services.CategoryService;
import org.onlineshopping.services.ContactService;
import org.onlineshopping.services.ProductServices;
import org.onlineshopping.services.RegisterService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

@Controller
public class AdminController {
	@Autowired
	RegisterService registerService;
	@Autowired
	ProductServices prodService;
	@Autowired
	CategoryService catService;
	@Autowired
	ContactService contService;

	// ADMIN PAGE

	@GetMapping({ "/admin", "/catList", "/userList" })
	public String homePage(Map<String, Object> map) {
		// Category List
		List<CategoryModel> catList = catService.getAllCategory();
		catList.forEach((l) -> System.out.println(l));

		// Users List
		List<UserModel> userList = registerService.getAllUsers();
		userList.forEach((l) -> System.out.println(l));

		// ProductList
		List<ProductModel> list = prodService.getAllProduct();
		list.forEach((l) -> System.out.println(l));

		map.put("productList", list);
		map.put("categoryList", catList);
		map.put("userList", userList);

		return "Admin";
	}

	// Total Category

	@GetMapping("catList")
	public String categoryList(Map<String, List<CategoryModel>> map) {
		List<CategoryModel> catList = catService.getAllCategory();
		catList.forEach((l) -> System.out.println(l));

		map.put("categoryList", catList);
		return "Admin";
	}

	// Total Users

	@GetMapping("userList")
	public String userList(Map<String, List<UserModel>> map) {
		List<UserModel> userList = registerService.getAllUsers();
		userList.forEach((l) -> System.out.println(l));

		map.put("userList", userList);
		return "Admin";
	}

	// Admin Page

	@GetMapping("/dashBoard")
	public String UserPage() {
		return "redirect:/";
	}

	// CART PAGE

	@GetMapping("/cart")
	public String showCarts() {
		return "Cart";
	}

	// Contact Information

	@GetMapping("/contacts")
	public String showContactInfo(Map<String, List<ContactUsModel>> map) {
		List<ContactUsModel> list = contService.getAllContacts();
		list.forEach((l) -> System.out.println(l));

		map.put("contactList", list);
		System.out.println("List Size: " + list.size());
		return "viewContact";
	}

	// ADD PRODUCTS
	@GetMapping("/AddProduct")
	public String newProduct() {
		return "AddProduct";
	}

	@PostMapping("/AddProduct")
	public String saveProduct(ProductModel prdModel, Map<String, String> map) {
		boolean b = prodService.isAddProduct(prdModel);
		if (b) {
			map.put("msg", "Product Add Success...");
		} else {
			map.put("msg", " Failed...");
		}
		return "AddProduct";
	}

	// ADD CATEGORY

	@GetMapping("/addCategory")
	public String newCategory() {
		return "AddCategory";
	}

	@PostMapping("/addCategory")
	public String saveCategory(CategoryModel catModel, Map<String, String> map) {
		boolean b = catService.isAddCategory(catModel);
		if (b) {
			map.put("msg", "Category Add Success...");
		} else {
			map.put("msg", " Failed...");
		}
		return "AddCategory";
	}

	// VIEW PRODUCTS

	@GetMapping("/viewProduct")
	public String showProduct(Map<String, List<ProductModel>> map) {
		List<ProductModel> list = prodService.getAllProduct();
		list.forEach((l) -> System.out.println(l));

		map.put("productList", list);
		// map.put("productSize", list.size());//1
		System.out.println("List Size: " + list.size());
		return "viewProduct";
	}

	// VIEW PRODUCTS

	@GetMapping("/updateProduct")
	public String updateProduct(Map<String, List<ProductModel>> map) {
		List<ProductModel> list = prodService.getAllProduct();
		map.put("productList", list);
		
		return "updateProd";
	}

	// VIEW USER

	@GetMapping("/viewUsers")
	public String showUsers(Map<String, List<UserModel>> map) {
		List<UserModel> list = registerService.getAllUsers();
		list.forEach((l) -> System.out.println(l));

		map.put("userList", list);
		// map.put("poductSize", list.size());//1
		System.out.println("List Size: " + list.size());
		return "viewUsers";
	}
}
