package org.onlineshopping.model;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class UserModel 
{
	private int userid;
	private String name;
	private String email;
	private String password;
	private String contact		;
	private String address;
    private String role;
}
