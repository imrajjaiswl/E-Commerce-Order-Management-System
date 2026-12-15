package com.ecommerce.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ecommerce.request.OrderRequest;
import com.ecommerce.response.OrderResponse;
import com.ecommerce.service.OrderService;

@Controller
@RequestMapping("/order")
public class OrderController {

	@Autowired
	private OrderService orderService;

	// SOP 1: Place Order
	@PostMapping("/place")
	public String placeOrder(@ModelAttribute OrderRequest orderRequest, Model model) {

		System.out.println("OrderController.placeOrder()::::::::::::::::");

		OrderResponse response = orderService.placeOrder(orderRequest);

		model.addAttribute("orderResponse", response);

		return "order-confirmation";
	}

	// SOP 2: Track Order
	@PostMapping("/track")
	public String trackOrder(@RequestParam("orderId") int orderId, Model model) {

		System.out.println("OrderController.trackOrder()::::::::::::::::");

		// Step 1: Call Service Layer
		 OrderResponse response = orderService.trackOrder(orderId);

		// Step 2: Check Order Availability
		 if (response == null) {
		        model.addAttribute("errorMessage", "Order ID not found.");
		    } else {
		        model.addAttribute("orderResponse", response);
		    }

		// Step 3: Return View
		return "track-order";
	}
}
