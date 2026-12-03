package com.tka.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.tka.model.Product;
import com.tka.service.ProductService;

@Controller
public class ProductController {

	@Autowired
	ProductService productService;
	
	@GetMapping("/get-product-by-category/{category}")
	public String getProductByCategory(@PathVariable String category, Model model) {

	    if (category.equals("HomeKitchen")) {
	        category = "Home & Kitchen";
	    }

	    List<Product> products = productService.getProductsByCategory(category);

	    model.addAttribute("products", products);
	    model.addAttribute("category", category);
 
	    return "categoryProducts";
	}
	
	@GetMapping("/all-products")
	public String getAllProducts(Model model) {
		List<Product> products = productService.getAllProducts();
		
		model.addAttribute("products", products);
	    model.addAttribute("category", "All Products");

	    return "categoryProducts";
	}
	
	@GetMapping("/search")
	public String searchProducts(String keyword, Model model) {

	    List<Product> products = productService.searchProducts(keyword);

	    model.addAttribute("products", products);
	    model.addAttribute("category", "Search Results");
	    model.addAttribute("keyword", keyword);

	    return "categoryProducts";
	}
}


