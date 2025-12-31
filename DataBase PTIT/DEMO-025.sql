create table REVIEW (
  ReviewID int primary key,
  CustID int not null unique,
  ProductID int not null unique,
  Rating TINYINT not null check (Rating between 1 and 5),
  Comment varchar(500),
  CreatedAt TIMESTAMP not null default current_timestamp,
  foreign key (CustID) references CUSTOMER (CustID),
  foreign key (ProductID) references PRODUCT (ProductID)
)