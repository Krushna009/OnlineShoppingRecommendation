package org.onlineshopping.model;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class ProductModel 
{
	private int productId;
	private String name;
	private String category;
	private double price;
	private String description;
	private String image;
	private int stock;
	private int categoryId;
}
