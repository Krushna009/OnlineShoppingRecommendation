package org.onlineshopping.controller;

	import java.util.List;
import java.util.Map;

import org.onlineshopping.model.ProductModel;
import org.onlineshopping.model.UserModel;
import org.onlineshopping.services.ProductServices;
import org.onlineshopping.services.RegisterService;
	import org.springframework.beans.factory.annotation.Autowired;
	import org.springframework.stereotype.Controller;
	import org.springframework.web.bind.annotation.GetMapping;
	import org.springframework.web.bind.annotation.PostMapping;

	@Controller
public class AdminController 
{
	    @Autowired
	    RegisterService registerService;  
	    @Autowired
	    ProductServices prodService;
	    
	    @GetMapping("/")
	    public String homePage()
	    {
	    	return "Admin";
	    }
	    @GetMapping("/AddProduct")
	    public String newProduct()
	    {
	    	return "AddProduct";
	    }
	    @PostMapping("/AddProduct")
	    public String saveProduct(ProductModel productModel,Map<String,String>map)
	    {
	    	boolean b = prodService.isAddProduct(productModel);
	    	if(b) 
	        {
	            map.put("msg", "Product Add Success...");
	        } 
	        else 
	        {
	            map.put("msg", " Failed...");
	        }

	    	return "AddProduct";
	    }
	    @GetMapping("/viewProduct")
		public String ShowProduct(Map <String,List<ProductModel>> map)
		{
			List<ProductModel> list = prodService.getAllProduct();
			list.forEach((l)->System.out.println(l));
		
				map.put("productList", list);
				
				System.out.println("List Size: " + list.size());
			return "viewProduct";
		}
	    @GetMapping("/newRegister")
	    public String newRegister()
	    {
	    	return "register";
	    }
	    @PostMapping("/register")
	    public String saveRegister(UserModel userModel, Map<String,String> map) 
	    {

	        boolean b = registerService.isAddNewRegister(userModel);

	        if(b) 
	        {
	            map.put("msg", "Register Success...");
	        } 
	        else 
	        {
	            map.put("msg", "Register Failed...");
	        }

	        return "register";   // <-- Must match your JSP name
	    }  
	    
}
