-- DROP TABLES IN CASE THEY EXIST
DROP TABLE IF EXISTS product_listings;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS farmers;
DROP TABLE IF EXISTS provinces;

-- Create Provinces
CREATE TABLE provinces(
	province_id INT PRIMARY KEY IDENTITY(1,1),
	province_name VARCHAR(150) NOT NULL UNIQUE 
);

-- Create Provinces
CREATE TABLE categories(
	category_id INT PRIMARY KEY IDENTITY(1,1),
	category_name VARCHAR(150) NOT NULL UNIQUE 
);
-- Create Farmers
CREATE TABLE farmers (
	farmer_id INT PRIMARY KEY IDENTITY(1,1),
	full_name VARCHAR(150) NOT NULL,
	email VARCHAR(255) NOT NULL UNIQUE,
	phone_number CHAR(10) NOT NULL,
	farm_name NVARCHAR(200) NOT NULL,
	location VARCHAR(200) NOT NULL,
	province_id INT NOT NULL REFERENCES provinces(province_id),
	rating DECIMAL(3,2) DEFAULT 0.00 CHECK (rating BETWEEN 0 AND 5),
	is_verified BIT DEFAULT 0,
	created_at DATETIME DEFAULT SYSUTCDATETIME()
	);

-- Create Products
CREATE TABLE product_listings (
	listing_id INT PRIMARY KEY IDENTITY(1,1),
	farmer_id INT NOT NULL REFERENCES farmers(farmer_id),
	product_name VARCHAR(200) NOT NULL CHECK (LEN(product_name) >= 3),
	category_id INT NOT NULL REFERENCES categories(category_id),
	price_per_kg DECIMAL(10,2) NOT NULL CHECK (price_per_kg > 0),
	quantity_kg DECIMAL(10,2) NOT NULL CHECK (quantity_kg > 0),
	is_available BIT DEFAULT 1,
	haverst_date DATE NOT NULL,
	date_listed DATETIME DEFAULT CURRENT_TIMESTAMP,
	description VARCHAR(500) NULL,
	CONSTRAINT FK_product_farmer FOREIGN KEY (farmer_id) REFERENCES farmers
	);

-- Create Buyers
CREATE TABLE buyer (
	buyer_id INT PRIMARY KEY IDENTITY(1,1),
	full_name VARCHAR(150) NOT NULL,
	email VARCHAR(255) NOT NULL,
	phone_number CHAR(10) NOT NULL,
	buyer_type_id INT NOT NULL REFERENCES buyer_types(buyer_type_id),
	location VARCHAR(200) NOT NULL,
	created_at DATETIME DEFAULT CURRENT_TIMESTAMP
	);

-- Create Buyers
