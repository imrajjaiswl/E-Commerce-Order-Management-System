# E-Commerce Order Management System

E-Commerce Order Management System is a web-based E-Commerce Order Management System developed using **Java, Spring MVC, Hibernate/JPA, JSP, and MySQL**. It allows customers to place orders and track their orders using an Order ID.

## Project Overview

The application provides two main operations:

1. **Place Order** – Customers enter their details, product information, quantity, and delivery address to place an order.
2. **Track Order** – Customers enter an Order ID to view the corresponding order details and current order status.

The application follows a layered architecture to separate the presentation, controller, service, and data-access responsibilities.

## Features

### 1. Place Order

- Accept customer name and mobile number.
- Accept product name and quantity.
- Accept delivery address.
- Validate mandatory input fields.
- Generate a unique Order ID using the database-generated primary key.
- Capture the order date.
- Set the initial order status to `PLACED`.
- Save order information in the MySQL database.
- Display an order confirmation page with the generated Order ID and order details.

### 2. Track Order

- Allow a customer to search using an Order ID.
- Retrieve the order details from the database.
- Display customer, product, quantity, delivery address, order date, and current status.
- Display an appropriate message when the Order ID does not exist.

### 3. Order Status

The application supports the following order statuses:

- `PLACED`
- `CONFIRMED`
- `PROCESSING`
- `SHIPPED`
- `DELIVERED`
- `CANCELLED`

A newly placed order is assigned the initial status `PLACED`. The current status is stored in the `ORDERS` table and can be updated in the database during testing.

## Technology Stack

| Technology | Purpose |
|---|---|
| Java | Application programming language |
| Spring Framework | Application configuration and dependency injection |
| Spring MVC | Web MVC architecture and request handling |
| JSP | User interface and server-side view rendering |
| Hibernate / JPA | Object-relational mapping and database persistence |
| Spring Data JPA | Repository-based data access |
| MySQL 8 | Relational database |
| Maven | Dependency management and build |
| Apache Tomcat 10.1 | Web application server |
| HTML and CSS | Page structure and styling |
| Eclipse IDE | Development environment |

## Application Architecture

The project follows a layered structure:

```text
Browser
   |
   v
JSP Views
   |
   v
Spring MVC Controller
   |
   v
Service Layer
   |
   v
Repository Layer
   |
   v
Hibernate / JPA
   |
   v
MySQL Database
```

### Layer Responsibilities

| Layer | Responsibility |
|---|---|
| Controller | Handles incoming HTTP requests and selects the JSP view |
| Request | Holds the data submitted through the Place Order form |
| Service | Implements order placement and order tracking business logic |
| Repository | Performs database operations |
| Entity | Maps the Java order object to the database table |
| Response | Holds the order data sent from the service layer to the JSP |
| JSP | Displays forms, confirmation details, and tracking results |
| Enum | Defines the supported order status values |

## Project Structure

```text
E-Commerce Order Management System/
│
├── src/main/java/
│   └── com/ecommerce/
│       ├── controller/
│       │   └── OrderController.java
│       │
│       ├── entity/
│       │   └── OrderEntity.java
│       │
│       ├── enums/
│       │   └── OrderStatus.java
│       │
│       ├── repository/
│       │   └── OrderRepository.java
│       │
│       ├── request/
│       │   └── OrderRequest.java
│       │
│       ├── response/
│       │   └── OrderResponse.java
│       │
│       └── service/
│           └── OrderService.java
│
├── src/main/resources/
│   └── application.properties
│
└── src/main/webapp/
    ├── index.jsp
    └── WEB-INF/
        ├── web.xml
        ├── ecommerce-servlet.xml
        └── views/
            ├── order-confirmation.jsp
            └── track-order.jsp
```

## Database Design

### Database

Create the database in MySQL:

```sql
CREATE DATABASE ecommerce_db;
```

The application uses one main table named `ORDERS`.

### ORDERS Table

| Column | Description |
|---|---|
| `order_id` | Unique order identifier and primary key |
| `customer_name` | Customer name |
| `mobile_number` | Customer mobile number |
| `product_name` | Ordered product name |
| `quantity` | Ordered quantity |
| `delivery_address` | Customer delivery address |
| `order_date` | Date on which the order was placed |
| `order_status` | Current order status |

Hibernate/JPA is configured to manage the entity-to-table mapping. With schema generation configured as `update`, Hibernate can create or update the mapped table when the application starts.

### Updating an Order Status for Testing

For example, to change an order's status:

```sql
UPDATE ORDERS
SET order_status = 'SHIPPED'
WHERE order_id = 1;
```

Use an existing Order ID in the `WHERE` condition.

## Configuration

Update `src/main/resources/application.properties` with your local MySQL connection details:

```properties
jdbc.driver=com.mysql.cj.jdbc.Driver
jdbc.url=jdbc:mysql://localhost:3306/ecommerce_db?serverTimezone=UTC
jdbc.username=root
jdbc.password=YOUR_MYSQL_PASSWORD

hibernate.dialect=org.hibernate.dialect.MySQLDialect
hibernate.hbm2ddl.auto=update
hibernate.show_sql=true
hibernate.format_sql=true
```

Replace `YOUR_MYSQL_PASSWORD` with your local MySQL password. Do not commit real database credentials to a public repository.

The Spring MVC XML configuration is located at:

```text
src/main/webapp/WEB-INF/ecommerce-servlet.xml
```

The DispatcherServlet configuration filename must match the servlet name configured in `web.xml`.

## How to Run the Project

### Prerequisites

Install and configure:

- JDK 21
- Apache Maven
- MySQL 8
- Apache Tomcat 10.1
- Eclipse IDE or another Java IDE

### Setup Steps

1. Clone or download the project.
2. Import the project into Eclipse as an existing Maven project.
3. Create the MySQL database:

   ```sql
   CREATE DATABASE ecommerce_db;
   ```

4. Update the MySQL username and password in `application.properties`.
5. Make sure Maven dependencies are downloaded and the project has no build errors.
6. Configure Apache Tomcat 10.1 in Eclipse.
7. Add the project to the Tomcat server.
8. Start MySQL and Tomcat.
9. Open the application in a browser:

   ```text
   http://localhost:8080/E-Commerce Order Management System/
   ```

If your Tomcat port or application context path is different, update the URL accordingly.

## Application Workflow

### Place Order Workflow

1. Customer opens the E-Commerce Order Management System home page.
2. Customer fills in the order form.
3. The form submits the data to the Spring MVC controller.
4. The controller passes the request to the service layer.
5. The service creates an order entity and assigns the order date and initial status `PLACED`.
6. The repository saves the order through JPA/Hibernate.
7. The database generates the Order ID.
8. The application displays the order confirmation page.

### Track Order Workflow

1. Customer enters an Order ID.
2. The request is submitted to the tracking endpoint.
3. The controller calls the service layer.
4. The service retrieves the order using the repository.
5. If the order exists, its details and current status are displayed.
6. If the order does not exist, the application displays an Order ID not found message.

## Main Application Endpoints

| Operation | HTTP Method | URL Path |
|---|---|---|
| Place Order | `POST` | `/order/place` |
| Track Order | `POST` | `/order/track` |

The full local URL for placing an order is:

```text
http://localhost:8080/E-Commerce Order Management System/order/place
```

The full local URL for tracking an order is:

```text
http://localhost:8080/E-Commerce Order Management System/order/track
```

## Scope and Limitations

The project focuses on basic order placement and order tracking.

The following features are outside the current project scope:

- Product catalogue and product search
- Customer registration and login
- Online payment integration
- Shipping or courier integration
- Order status history
- Microservices architecture
- REST API implementation
- Spring Boot
- Kafka
- Spring Security

## Future Enhancements

Possible enhancements, outside the current requirements, include:

- Customer authentication and order history
- Product catalogue management
- Payment gateway integration
- Admin interface for order status updates
- Order status history and notifications

## Author

**Rajkumar Jaiswal**

---

**Project:** E-Commerce Order Management System  
**Domain:** E-Commerce  
**Primary Operations:** Place Order and Track Order
