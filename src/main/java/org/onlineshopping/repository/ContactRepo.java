package org.onlineshopping.repository;

import java.util.List;

import org.onlineshopping.model.ContactUsModel;
import org.springframework.stereotype.Repository;

@Repository
public interface ContactRepo 
{
	public boolean isAddContactInfo(ContactUsModel contactModel);
	List<ContactUsModel> getAllContacts();
}
