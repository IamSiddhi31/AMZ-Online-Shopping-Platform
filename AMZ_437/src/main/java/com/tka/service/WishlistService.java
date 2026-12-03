package com.tka.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.model.Wishlist;
import com.tka.repo.WishlistRepo;

@Service
public class WishlistService {

	@Autowired
	WishlistRepo wishlistRepo;

	public void addToWishlist(Integer customerId, int productId) {

		 Wishlist wishlist = wishlistRepo.findByCustomerIdAndProductId(customerId, productId);

	        if (wishlist == null) {

	            Wishlist newWishlist = new Wishlist(customerId, productId);

	            wishlistRepo.save(newWishlist);
	        }
	}

	public List<Wishlist> getWishlistItems(Integer customerId) {
        return wishlistRepo.findByCustomerId(customerId);
	}

	public void removeFromWishlist(int wishlistId) {
        wishlistRepo.deleteById(wishlistId);		
	}
}
