
package com.tka.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Cart;
import com.tka.model.Customer;
import com.tka.model.Orders;
import com.tka.model.Product;
import com.tka.service.CartService;
import com.tka.service.CustomerService;
import com.tka.service.OrderService;
import com.tka.service.ProductService;

import jakarta.servlet.http.HttpSession;

@Controller
public class OrderController {

    @Autowired
    OrderService orderService;

    @Autowired
    CustomerService customerService;

    @Autowired
    ProductService productService;

    @Autowired
    CartService cartService;


    // Buy Now - Direct GET
    @GetMapping("/buy-now")
    public String buyNow(HttpSession session, Model model) {

        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        Customer customer = customerService.getCustomerById(customerId);

        List<Cart> cartItems = cartService.getCartItems(customerId);

        if (cartItems.isEmpty()) {
            return "redirect:/my-cart";
        }

        List<Integer> selectedCartIds = new ArrayList<>();

        for (Cart item : cartItems) {
            selectedCartIds.add(item.getId());

            Product product = productService.getProductById(item.getProductId());
            item.setProduct(product);
        }

        session.setAttribute("selectedCartIds", selectedCartIds);

        model.addAttribute("customer", customer);
        model.addAttribute("cartItems", cartItems);

        return "buyNow";
    }


    // Place Order
    @PostMapping("/place-order")
    @SuppressWarnings("unchecked")
    public String placeOrder(
            String name,
            String mobile,
            String address,
            String paymentMethod,
            HttpSession session) {

        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        List<Integer> selectedCartIds =
                (List<Integer>) session.getAttribute("selectedCartIds");

        if (selectedCartIds == null || selectedCartIds.isEmpty()) {
            return "redirect:/my-cart";
        }

        orderService.placeOrder(
                customerId,
                name,
                mobile,
                address,
                paymentMethod,
                selectedCartIds
        );

        // Remove selected IDs only after successful order
        session.removeAttribute("selectedCartIds");

        return "redirect:/my-orders";
    }


    // View My Orders
    @GetMapping("/my-orders")
    public String myOrders(HttpSession session, Model model) {

        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        List<Orders> orders = orderService.getMyOrders(customerId);

        model.addAttribute("orders", orders);

        return "myOrder";
    }


    // Cancel Order
    @PostMapping("/cancel-order")
    public String cancelOrder(int orderId, HttpSession session) {

        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        orderService.cancelOrder(orderId, customerId);

        return "redirect:/my-orders";
    }


    // Buy Selected Products
    @PostMapping("/buy-now")
    public String buySelectedProducts(
            @RequestParam("selectedCartIds") List<Integer> selectedCartIds,
            HttpSession session,
            Model model) {

        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        if (selectedCartIds == null || selectedCartIds.isEmpty()) {
            return "redirect:/my-cart";
        }

        Customer customer = customerService.getCustomerById(customerId);

        List<Cart> cartItems =
                orderService.getSelectedCartItems(customerId, selectedCartIds);

        if (cartItems.isEmpty()) {
            return "redirect:/my-cart";
        }

        // Store only validated cart IDs in session
        List<Integer> validSelectedIds = new ArrayList<>();

        for (Cart item : cartItems) {
            validSelectedIds.add(item.getId());
        }

        session.setAttribute("selectedCartIds", validSelectedIds);

        model.addAttribute("customer", customer);
        model.addAttribute("cartItems", cartItems);

        return "buyNow";
    }

}

