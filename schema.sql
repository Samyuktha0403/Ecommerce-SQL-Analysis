-- Create Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

INSERT INTO customers VALUES
(1, 'Alice', 'New York', '2023-01-10'),
(2, 'Bob', 'Los Angeles', '2023-02-15'),
(3, 'Charlie', 'Chicago', '2023-03-20'),
(4, 'David', 'Houston', '2023-04-25'),
(5, 'Emma', 'Phoenix', '2023-05-30');


-- Create Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 1000),
(102, 'Phone', 'Electronics', 600),
(103, 'Headphones', 'Accessories', 100),
(104, 'Shoes', 'Fashion', 150),
(105, 'Watch', 'Fashion', 200);


-- Create Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders VALUES
(1001, 1, '2023-06-01'),
(1002, 2, '2023-06-05'),
(1003, 1, '2023-06-10'),
(1004, 3, '2023-06-15'),
(1005, 4, '2023-06-20');


-- Create Order Items Table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 2),
(3, 1002, 102, 1),
(4, 1003, 104, 1),
(5, 1003, 105, 1),
(6, 1004, 101, 1),
(7, 1005, 103, 3);