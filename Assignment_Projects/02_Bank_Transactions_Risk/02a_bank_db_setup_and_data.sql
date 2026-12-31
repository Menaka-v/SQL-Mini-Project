-- table renamed to banktrans for shorter queries

use retailanalyticsdb;
CREATE TABLE sales_data (
    order_id INT PRIMARY KEY,
    order_date DATE,
    category VARCHAR(50),
    product VARCHAR(50),
    region VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10, 2),
    total_amount DECIMAL(10, 2),
    payment_method VARCHAR(50)
);

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/path/to/Clean_Sales_Project_Data.csv'
INTO TABLE sales_data
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;
