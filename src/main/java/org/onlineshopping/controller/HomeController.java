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
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

@Controller
public class HomeController 
{
		@Autowired
	    RegisterService registerService;  
	    @Autowired	    ProductServices prodService;
	    @Autowired
	    CategoryService catService;
	    @Autowired
	    ContactService contactService;
	    
	    // Land PAGE
	    
	    @GetMapping("/")
	    public String homePage()
	    {
	    	return "landPage";
	    }
	    @GetMapping("mainPage")
	    public String returnHomePage()
	    {
	    	return "landPage";
	    }
	    
	    
	    //User Register 
	    
	    
	    @GetMapping("/register")
	    public String registerPage()
	    {
	    	return "register";
	    }
	    @PostMapping("/register")
	    public String saveUser(UserModel userModel, Map<String, String> map)
	    {
	        boolean status = registerService.isAddNewRegister(userModel);

	        if(status)
	        {
	            map.put("msg", "Registration Successful...");
	            return "login";   // redirect to login page
	        }
	        else
	        {
	            map.put("msg", "Registration Failed...");
	            return "register";
	        }
	    }
	    
	    
	    //Cart Page
	    
	    @GetMapping("/Cart")
	    public String cartPage()
	    {
	    	return "Cart";
	    }
	    
	    
	    //Contact Us
	    
	    @GetMapping("/saveContact")
	    public String saveContactInfo()
	    {
	    	return "ContactUs";
	    }
	    @PostMapping("/saveContact")
	    public String ContactUsPage(ContactUsModel contactModel, Map<String,String>map)
	    {
	    	boolean status = contactService.isAddContactInfo(contactModel);
	    	if(status)
	    	{
	    		map.put("msg", "Review Added");
	    	}
	    	else
	    	{
	    		map.put("msg", "Review Not Added");
	    	}
	    	return "ContactUs";
	    }
	    
	    
	    //Login Page
	    
	    
	    @PostMapping("/login1")
	    public String loginUser(@RequestParam("email") String email,
	                            @RequestParam("password") String password,
	                            Model model,
	                            RedirectAttributes redirectAttrs,
	                            HttpSession session) {

	        UserModel user = registerService.getUserByMailAndPassword(email, password);

	        if (user != null) {
	        	String role=registerService.getRole(email);
	        	if(role.equals("user")) {
	        		model.addAttribute("user", user);
	        		return "landPage";
	        	}else  {
	        		
	        		return "redirect:/admin";
	        	}
	        		
	           
	        } else {
	            redirectAttrs.addFlashAttribute("error", "Invalid email or password!");
	            return "redirect:/login";
	        }
	    }
	    
	    
	   @GetMapping("/login")
	    public String loginPage()
	    {
	    	return "login";
	    }
	    
	    
	    //Category Page
	  
	    @GetMapping("/category")
	    public String categoryPage(
	            @RequestParam(value = "category", required = false) String category,
	            Model model) {

	        // Category List
	        List<CategoryModel> catList = catService.getAllCategory();
	        model.addAttribute("catList", catList);

	        // Product List
	        List<ProductModel> productList;

	        if (category == null || category.equals("All")) {
	            productList = prodService.getAllProduct();
	        } else {
	            productList = prodService.getProductByCategory(category);
	        }

	        model.addAttribute("productList", productList);

	        // Debug output
	        productList.forEach(p -> System.out.println(p));

	        return "category";
	    }
	    
	    
	    
	    //ViewProductDetails
	    
	    @GetMapping("/view")		
	    public String viewProductDetails()
	    {
	    	return "viewProdDetails";
	    }
}
