package org.onlineshopping.services;

import java.util.List;

import org.onlineshopping.model.ContactUsModel;
import org.onlineshopping.repository.ContactRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service("ContactService")
public class ContactServiceImpl implements ContactService
{
	@Autowired
	ContactRepo contactRepo;
	@Override
	public boolean isAddContactInfo(ContactUsModel contactModel) {
		// TODO Auto-generated method stub
		return contactRepo.isAddContactInfo(contactModel);
	}
	@Override
	public List<ContactUsModel> getAllContacts() {
	
		return contactRepo.getAllContacts();
	}

}
