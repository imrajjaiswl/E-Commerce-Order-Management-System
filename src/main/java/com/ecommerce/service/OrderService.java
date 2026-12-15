package com.ecommerce.service;

import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ecommerce.entity.OrderEntity;
import com.ecommerce.enums.OrderStatus;
import com.ecommerce.repository.OrderRepository;
import com.ecommerce.request.OrderRequest;
import com.ecommerce.response.OrderResponse;

@Service
public class OrderService {

	@Autowired
	private OrderRepository orderRepository;

	// SOP 1: Place Order

	public OrderResponse placeOrder(OrderRequest orderRequest) {

		System.out.println("OrderService.placeOrder()........");

		// Step 1: Create Entity Object

		OrderEntity orderEntity = new OrderEntity();

		// Step 2: Set Order Details

		orderEntity.setCustomerName(orderRequest.getCustomerName());
		orderEntity.setMobileNumber(orderRequest.getMobileNumber());
		orderEntity.setProductName(orderRequest.getProductName());
		orderEntity.setQuantity(orderRequest.getQuantity());
		orderEntity.setDeliveryAddress(orderRequest.getDeliveryAddress());

		// Step 3: Set Order Date and Status

		orderEntity.setOrderDate(LocalDate.now(ZoneId.of("Asia/Kolkata")));

		orderEntity.setOrderStatus(OrderStatus.PLACED);

		// Step 4: Save Order

		OrderEntity savedOrder = orderRepository.save(orderEntity);

		System.out.println("Order placed successfully. Order ID: " + savedOrder.getOrderId());

		// Step 5: Create Response Object

		OrderResponse response = new OrderResponse();

		response.setOrderId(savedOrder.getOrderId());
		response.setCustomerName(savedOrder.getCustomerName());
		response.setMobileNumber(savedOrder.getMobileNumber());
		response.setProductName(savedOrder.getProductName());
		response.setQuantity(savedOrder.getQuantity());
		response.setDeliveryAddress(savedOrder.getDeliveryAddress());
		response.setOrderDate(savedOrder.getOrderDate());
		response.setOrderStatus(savedOrder.getOrderStatus());

		// Step 6: Return Response

		return response;
	}

	// SOP 2: Track Order

	public OrderResponse trackOrder(int orderId) {

		System.out.println("OrderService.trackOrder()........");

		// Step 1: Find Order By ID

		Optional<OrderEntity> optionalOrder = orderRepository.findById(orderId);

		// Step 2: Check Order Availability

		if (optionalOrder.isEmpty()) {
			return null;
		}

		OrderEntity orderEntity = optionalOrder.get();

		// Step 3: Create Response Object

		OrderResponse response = new OrderResponse();

		response.setOrderId(orderEntity.getOrderId());
		response.setCustomerName(orderEntity.getCustomerName());
		response.setMobileNumber(orderEntity.getMobileNumber());
		response.setProductName(orderEntity.getProductName());
		response.setQuantity(orderEntity.getQuantity());
		response.setDeliveryAddress(orderEntity.getDeliveryAddress());
		response.setOrderDate(orderEntity.getOrderDate());
		response.setOrderStatus(orderEntity.getOrderStatus());

		// Step 4: Return Response

		return response;
	}
}
