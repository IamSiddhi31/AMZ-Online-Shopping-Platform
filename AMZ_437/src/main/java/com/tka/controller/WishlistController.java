package com.tka.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.tka.model.Product;
import com.tka.model.Wishlist;
import com.tka.service.ProductService;
import com.tka.service.WishlistService;

import jakarta.servlet.http.HttpSession;

@Controller
public class WishlistController {

	@Autowired
	WishlistService wishlistService;

	@Autowired
	ProductService productService;

	@PostMapping("/add-to-wishlist")
	public String addToWishlist(int productId, HttpSession session) {

		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		wishlistService.addToWishlist(customerId, productId);

		return "redirect:/all-products";
	}
	
	@GetMapping("/my-wishlist")
	public String getMyWishlist(HttpSession session, Model model) {

	    Integer customerId = (Integer) session.getAttribute("loginId");

	    if (customerId == null) {
	        return "redirect:/login";
	    }

	    List<Wishlist> wishlistItems = wishlistService.getWishlistItems(customerId);

	    for (Wishlist item : wishlistItems) {

	        Product product = productService.getProductById(item.getProductId());

	        item.setProduct(product);
	    }

	    model.addAttribute("wishlistItems", wishlistItems);

	    return "myWishlist";
	}
	
	@PostMapping("/remove-from-wishlist")
	public String removeFromWishlist(int wishlistId, HttpSession session) {

	    Integer customerId = (Integer) session.getAttribute("loginId");

	    if (customerId == null) {
	        return "redirect:/login";
	    }

	    wishlistService.removeFromWishlist(wishlistId);

	    return "redirect:/my-wishlist";
	}
}
