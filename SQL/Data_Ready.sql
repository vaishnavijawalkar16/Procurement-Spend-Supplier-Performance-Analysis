CREATE DATABASE procurement_analysis;
USE procurement_analysis;
SHOW Databases;

SELECT * FROM cleaned_data;

UPDATE cleaned_data
SET 
  `Order_Date` = STR_TO_DATE(NULLIF(TRIM(`Order_Date`), ''), '%d-%m-%Y'),
  `Delivery_Date` = STR_TO_DATE(NULLIF(TRIM(`Delivery_Date`), ''), '%d-%m-%Y');

UPDATE cleaned_data
SET 
  `Unit_Price` = NULLIF(TRIM(REPLACE(REPLACE(REPLACE(`Unit_Price`, ',', ''), '$', ''), '₹', '')), ''),
  `Negotiated_Price` = NULLIF(TRIM(REPLACE(REPLACE(REPLACE(`Negotiated_Price`, ',', ''), '$', ''), '₹', '')), ''),
  `Quantity` = NULLIF(TRIM(REPLACE(`Quantity`, ',', '')), ''),
  `Defective_Units` = NULLIF(TRIM(REPLACE(`Defective_Units`, ',', '')), '');

ALTER TABLE cleaned_data
	CHANGE COLUMN `ï»¿PO_ID` PO_ID VARCHAR(50),
    MODIFY COLUMN `Supplier` VARCHAR(50),
    MODIFY COLUMN `Order_Date` DATE,
    MODIFY COLUMN `Delivery_Date` DATE,
    MODIFY COLUMN `Item_Category` VARCHAR(50),
    MODIFY COLUMN `Order_Status` VARCHAR(50),
    MODIFY COLUMN `Quantity` INT,
    MODIFY COLUMN `Unit_Price` DOUBLE,
    MODIFY COLUMN `Negotiated_Price` DOUBLE,
    MODIFY COLUMN `Defective_Units` INT,
    MODIFY COLUMN `Compliance` VARCHAR(50);
    
SELECT * FROM cleaned_data;

DESCRIBE cleaned_data;

SELECT COUNT(*) AS total_records
FROM cleaned_data;