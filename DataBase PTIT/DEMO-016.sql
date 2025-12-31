alter table Orders 
modify order_id int NOT NULL AUTO_INCREMENT primary key,
modify customer_name VARCHAR(100) NOT NULL,
modify order_date DATE,
modify status enum('PENDING', 'PAID', 'SHIPPED', 'CANCELLED') not null default 'PENDING',
modify total_amount DECIMAL(10,2),
add payment_method enum('CASH', 'CARD', 'TRANSFER') not null default 'CASH';