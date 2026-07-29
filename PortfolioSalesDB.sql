CREATE DATABASE PortfolioSalesDB;
GO
USE PortfolioSalesDB;
GO
-- 1. إنشاء الجدول
CREATE TABLE sales_data (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_name NVARCHAR(100), -- استبدلنا VARCHAR بـ NVARCHAR عشان دعم اللغة العربية
    region NVARCHAR(50),
    category NVARCHAR(50),
    product_name NVARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(4,2)
);

-- 2. إدخال البيانات
INSERT INTO sales_data (order_id, order_date, customer_name, region, category, product_name, quantity, unit_price, discount) VALUES
(101, '2024-01-15', N'أحمد محمود', N'القاهرة', N'إلكترونيات', N'شاشة 27 بوصة', 2, 250.00, 0.05),
(102, '2024-01-18', N'سارة علي', N'الإسكندرية', N'إلكترونيات', N'كيبورد ميكانيكي', 5, 80.00, 0.00),
(103, '2024-02-01', N'محمد حسن', N'الجيزة', N'إكسسوارات', N'ماوس وايرلس', 10, 25.00, 0.10),
(104, '2024-02-10', N'منى القاضي', N'القاهرة', N'إلكترونيات', N'شاشة 27 بوصة', 1, 250.00, 0.00),
(105, '2024-02-15', N'أحمد محمود', N'القاهرة', N'أجهزة', N'سماعة رأس', 3, 120.00, 0.15),
(106, '2024-03-02', N'عمر الشريف', N'الإسكندرية', N'إكسسوارات', N'ماوس وايرلس', 8, 25.00, 0.00),
(107, '2024-03-12', N'خالد يوسف', N'المنصورة', N'إلكترونيات', N'لابتوب جيمنج', 1, 1200.00, 0.05),
(108, '2024-03-20', N'سارة علي', N'الإسكندرية', N'أجهزة', N'سماعة رأس', 2, 120.00, 0.10),
(109, '2024-04-05', N'منى القاضي', N'القاهرة', N'إلكترونيات', N'لابتوب جيمنج', 2, 1200.00, 0.00),
(110, '2024-04-18', N'محمد حسن', N'الجيزة', N'إكسسوارات', N'كيبورد ميكانيكي', 4, 80.00, 0.05);
SELECT 
    order_id,
    customer_name,
    product_name,
    quantity,
    unit_price,
    discount,
    (quantity * unit_price) * (1 - discount) AS net_revenue
FROM sales_data;
SELECT 
    SUM((quantity * unit_price) * (1 - discount)) AS total_company_revenue
FROM sales_data;
SELECT 
    region,
    SUM((quantity * unit_price) * (1 - discount)) AS total_revenue
FROM sales_data
GROUP BY region
ORDER BY total_revenue DESC;
SELECT 
    category,
    SUM((quantity * unit_price) * (1 - discount)) AS total_revenue,
    SUM(quantity) AS total_units_sold
FROM sales_data
GROUP BY category
ORDER BY total_revenue DESC;
SELECT * FROM sales_data;