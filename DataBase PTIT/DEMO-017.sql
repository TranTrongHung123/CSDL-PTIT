alter table Products 
modify id int NOT NULL AUTO_INCREMENT primary key,
modify price DECIMAL(10,2) NOT NULL check (price >= 0),
modify status enum('ACTIVE', 'INACTIVE', 'DISCONTINUED') NOT NULL default 'ACTIVE',
modify created_at DATETIME default CURRENT_TIMESTAMP,
modify category VARCHAR(100) not null,
drop temp_note