package org.onlineshopping.services;

import java.util.List;

import org.onlineshopping.model.CategoryModel;
import org.onlineshopping.model.ContactUsModel;
import org.springframework.stereotype.Service;

@Service
public interface ContactService 
{
	public boolean isAddContactInfo(ContactUsModel contactModel);
	List<ContactUsModel> getAllContacts();
	
}
