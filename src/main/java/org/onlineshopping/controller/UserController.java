package org.onlineshopping.controller;

import java.util.List;
import java.util.Map;

import org.onlineshopping.model.ContactUsModel;
import org.onlineshopping.model.ProductModel;
import org.onlineshopping.services.ContactService;

import org.onlineshopping.services.ProductServices;
import org.onlineshopping.services.RegisterService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;


@Controller
public class UserController 
{
	   /* @Autowired
	    ContactService contactService;
	    
	    @GetMapping("/")
	    public String homePage()
	    {
	    	return "UserPage";
	    }
	   @GetMapping("/cart")
	   public String showCarts()
	   {
		   return "Cart";
	   }
	   @GetMapping("/contact")
	   public String showContactUsPage()
	   {
		   return "ContactUs";
	   }
	   @PostMapping("/ContactUs")
	   public String saveContactInfo(ContactUsModel contactModel,Map<String,String> map)
	   {
		   boolean b = contactService.isAddContactInfo(contactModel);
			if(b) 
			{
				map.put("msg", "Thanks To Connect...");
			} 
			else 
			{
				 map.put("msg", " Failed...");
			}
			return "ContactUs"; 
	   }*/
}


