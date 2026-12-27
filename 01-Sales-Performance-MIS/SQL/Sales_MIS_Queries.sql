-- Tables mirror the Excel sheets: sales(Order_ID,Order_Date,Emp_ID,Product_ID,Qty,Status), employees, products
CREATE TABLE employees(Emp_ID VARCHAR(5) PRIMARY KEY, Emp_Name VARCHAR(30), Region VARCHAR(10), Target INT);
CREATE TABLE products(Product_ID VARCHAR(5) PRIMARY KEY, Product VARCHAR(30), Category VARCHAR(20), Unit_Price INT);
CREATE TABLE sales(Order_ID VARCHAR(5) PRIMARY KEY, Order_Date DATE, Emp_ID VARCHAR(5), Product_ID VARCHAR(5), Qty INT, Status VARCHAR(10));
INSERT INTO employees VALUES
('E01', 'Arun', 'North', 2500000),
('E02', 'Priya', 'South', 2400000),
('E03', 'Karthik', 'East', 2000000),
('E04', 'Divya', 'West', 1800000),
('E05', 'Rahul', 'North', 2200000),
('E06', 'Sneha', 'South', 1600000);
INSERT INTO products VALUES
('P01', 'Laptop', 'Electronics', 45000),
('P02', 'Printer', 'Electronics', 12000),
('P03', 'Office Chair', 'Furniture', 6500),
('P04', 'Desk', 'Furniture', 9000),
('P05', 'Router', 'Networking', 2500);
INSERT INTO sales VALUES
('O061', '2026-07-04', 'E06', 'P01', 9, 'Delivered'),
('O106', '2026-07-04', 'E01', 'P03', 7, 'Delivered'),
('O086', '2026-07-05', 'E04', 'P03', 9, 'Delivered'),
('O100', '2026-07-05', 'E03', 'P01', 1, 'Delivered'),
('O044', '2026-07-07', 'E05', 'P03', 11, 'Pending'),
('O049', '2026-07-08', 'E01', 'P03', 8, 'Delivered'),
('O058', '2026-07-08', 'E02', 'P05', 8, 'Pending'),
('O111', '2026-07-09', 'E03', 'P02', 6, 'Delivered'),
('O072', '2026-07-11', 'E01', 'P05', 8, 'Delivered'),
('O115', '2026-07-11', 'E04', 'P01', 5, 'Delivered'),
('O096', '2026-07-12', 'E05', 'P02', 2, 'Cancelled'),
('O033', '2026-07-14', 'E04', 'P05', 7, 'Delivered'),
('O006', '2026-07-16', 'E05', 'P05', 7, 'Delivered'),
('O065', '2026-07-16', 'E06', 'P03', 8, 'Delivered'),
('O073', '2026-07-17', 'E04', 'P03', 10, 'Cancelled'),
('O004', '2026-07-18', 'E02', 'P01', 9, 'Delivered'),
('O016', '2026-07-19', 'E01', 'P05', 7, 'Delivered'),
('O038', '2026-07-19', 'E02', 'P05', 7, 'Delivered'),
('O078', '2026-07-19', 'E06', 'P02', 7, 'Delivered'),
('O041', '2026-07-22', 'E02', 'P01', 12, 'Delivered'),
('O057', '2026-07-22', 'E06', 'P02', 3, 'Cancelled'),
('O107', '2026-07-22', 'E06', 'P04', 9, 'Delivered'),
('O114', '2026-07-24', 'E03', 'P01', 3, 'Delivered'),
('O088', '2026-07-27', 'E01', 'P03', 5, 'Delivered'),
('O071', '2026-07-28', 'E05', 'P01', 4, 'Delivered'),
('O040', '2026-07-30', 'E04', 'P04', 8, 'Delivered'),
('O062', '2026-08-05', 'E04', 'P02', 4, 'Delivered'),
('O077', '2026-08-05', 'E04', 'P01', 7, 'Delivered'),
('O081', '2026-08-05', 'E04', 'P02', 12, 'Cancelled'),
('O105', '2026-08-05', 'E04', 'P03', 1, 'Pending'),
('O008', '2026-08-06', 'E05', 'P01', 10, 'Delivered'),
('O031', '2026-08-07', 'E04', 'P05', 6, 'Delivered'),
('O059', '2026-08-07', 'E05', 'P05', 8, 'Delivered'),
('O119', '2026-08-07', 'E01', 'P05', 11, 'Delivered'),
('O037', '2026-08-08', 'E05', 'P01', 6, 'Delivered'),
('O117', '2026-08-09', 'E06', 'P05', 7, 'Delivered'),
('O083', '2026-08-11', 'E06', 'P04', 9, 'Delivered'),
('O029', '2026-08-15', 'E02', 'P02', 11, 'Delivered'),
('O089', '2026-08-16', 'E03', 'P02', 7, 'Pending'),
('O010', '2026-08-18', 'E03', 'P01', 9, 'Delivered'),
('O035', '2026-08-18', 'E01', 'P02', 8, 'Delivered'),
('O052', '2026-08-20', 'E03', 'P02', 8, 'Delivered'),
('O055', '2026-08-21', 'E04', 'P02', 7, 'Delivered'),
('O063', '2026-08-24', 'E03', 'P05', 4, 'Delivered'),
('O007', '2026-08-26', 'E01', 'P05', 3, 'Delivered'),
('O094', '2026-08-26', 'E01', 'P03', 2, 'Delivered'),
('O046', '2026-08-27', 'E05', 'P05', 9, 'Delivered'),
('O047', '2026-08-27', 'E05', 'P02', 4, 'Pending'),
('O048', '2026-08-28', 'E02', 'P05', 8, 'Delivered'),
('O104', '2026-08-28', 'E03', 'P02', 12, 'Delivered'),
('O116', '2026-08-29', 'E01', 'P05', 9, 'Pending'),
('O014', '2026-09-01', 'E01', 'P05', 5, 'Delivered'),
('O039', '2026-09-03', 'E03', 'P05', 6, 'Delivered'),
('O045', '2026-09-05', 'E05', 'P03', 3, 'Delivered'),
('O042', '2026-09-06', 'E04', 'P02', 9, 'Delivered'),
('O097', '2026-09-06', 'E01', 'P02', 4, 'Cancelled'),
('O110', '2026-09-06', 'E03', 'P03', 9, 'Delivered'),
('O093', '2026-09-07', 'E01', 'P01', 5, 'Delivered'),
('O027', '2026-09-10', 'E02', 'P04', 9, 'Delivered'),
('O092', '2026-09-10', 'E01', 'P02', 7, 'Pending'),
('O108', '2026-09-11', 'E05', 'P02', 12, 'Delivered'),
('O025', '2026-09-12', 'E02', 'P02', 7, 'Delivered'),
('O019', '2026-09-19', 'E03', 'P03', 10, 'Delivered'),
('O032', '2026-09-20', 'E02', 'P05', 10, 'Delivered'),
('O001', '2026-09-21', 'E02', 'P04', 11, 'Delivered'),
('O064', '2026-09-22', 'E03', 'P05', 7, 'Pending'),
('O056', '2026-09-24', 'E01', 'P04', 8, 'Delivered'),
('O112', '2026-09-24', 'E04', 'P01', 8, 'Delivered'),
('O095', '2026-09-25', 'E05', 'P04', 5, 'Delivered'),
('O015', '2026-09-26', 'E06', 'P04', 5, 'Delivered'),
('O017', '2026-09-26', 'E02', 'P04', 7, 'Delivered'),
('O036', '2026-09-26', 'E05', 'P01', 2, 'Delivered'),
('O060', '2026-09-28', 'E02', 'P05', 9, 'Delivered'),
('O051', '2026-10-02', 'E01', 'P02', 2, 'Delivered'),
('O085', '2026-10-02', 'E01', 'P03', 9, 'Delivered'),
('O034', '2026-10-09', 'E01', 'P04', 11, 'Delivered'),
('O103', '2026-10-09', 'E05', 'P03', 12, 'Delivered'),
('O082', '2026-10-10', 'E04', 'P02', 11, 'Pending'),
('O028', '2026-10-15', 'E03', 'P04', 4, 'Delivered'),
('O084', '2026-10-16', 'E02', 'P03', 6, 'Delivered'),
('O102', '2026-10-23', 'E01', 'P04', 11, 'Delivered'),
('O013', '2026-10-25', 'E03', 'P03', 4, 'Delivered'),
('O020', '2026-10-25', 'E01', 'P01', 5, 'Delivered'),
('O109', '2026-10-26', 'E02', 'P02', 5, 'Delivered'),
('O030', '2026-11-02', 'E05', 'P02', 5, 'Delivered'),
('O118', '2026-11-04', 'E02', 'P03', 12, 'Delivered'),
('O026', '2026-11-05', 'E01', 'P02', 8, 'Delivered'),
('O099', '2026-11-06', 'E06', 'P02', 5, 'Delivered'),
('O003', '2026-11-07', 'E02', 'P01', 2, 'Delivered'),
('O101', '2026-11-07', 'E05', 'P02', 9, 'Delivered'),
('O120', '2026-11-07', 'E02', 'P05', 9, 'Delivered'),
('O075', '2026-11-08', 'E05', 'P04', 9, 'Cancelled'),
('O087', '2026-11-09', 'E01', 'P01', 4, 'Cancelled'),
('O091', '2026-11-09', 'E05', 'P04', 12, 'Delivered'),
('O066', '2026-11-10', 'E04', 'P05', 3, 'Delivered'),
('O076', '2026-11-11', 'E03', 'P05', 4, 'Pending'),
('O067', '2026-11-12', 'E05', 'P01', 8, 'Delivered'),
('O043', '2026-11-13', 'E03', 'P02', 12, 'Delivered'),
('O012', '2026-11-14', 'E04', 'P03', 8, 'Delivered'),
('O002', '2026-11-15', 'E01', 'P03', 10, 'Delivered'),
('O005', '2026-11-22', 'E01', 'P02', 11, 'Delivered'),
('O011', '2026-11-22', 'E01', 'P05', 4, 'Delivered'),
('O050', '2026-12-02', 'E03', 'P04', 12, 'Cancelled'),
('O068', '2026-12-03', 'E01', 'P02', 3, 'Delivered'),
('O074', '2026-12-03', 'E05', 'P02', 12, 'Delivered'),
('O024', '2026-12-04', 'E01', 'P04', 1, 'Delivered'),
('O053', '2026-12-04', 'E01', 'P04', 11, 'Delivered'),
('O069', '2026-12-06', 'E06', 'P01', 9, 'Delivered'),
('O098', '2026-12-08', 'E03', 'P05', 4, 'Delivered'),
('O054', '2026-12-12', 'E01', 'P01', 7, 'Delivered'),
('O080', '2026-12-12', 'E06', 'P03', 3, 'Delivered'),
('O022', '2026-12-13', 'E05', 'P04', 5, 'Delivered'),
('O113', '2026-12-15', 'E02', 'P02', 9, 'Delivered'),
('O021', '2026-12-18', 'E01', 'P01', 12, 'Delivered'),
('O018', '2026-12-19', 'E01', 'P05', 10, 'Delivered'),
('O023', '2026-12-19', 'E03', 'P01', 8, 'Delivered'),
('O079', '2026-12-19', 'E03', 'P01', 3, 'Cancelled'),
('O090', '2026-12-21', 'E03', 'P04', 3, 'Delivered'),
('O009', '2026-12-22', 'E02', 'P01', 10, 'Delivered'),
('O070', '2026-12-22', 'E05', 'P05', 9, 'Delivered');

-- 1. Full order report (INNER JOIN)
SELECT s.Order_ID, e.Emp_Name, p.Product, s.Qty*p.Unit_Price AS Amount
FROM sales s
JOIN employees e ON s.Emp_ID=e.Emp_ID
JOIN products p ON s.Product_ID=p.Product_ID;

-- 2. Sales vs target by employee (LEFT JOIN, GROUP BY)
SELECT e.Emp_Name, e.Target, COALESCE(SUM(s.Qty*p.Unit_Price),0) AS Total_Sales
FROM employees e
LEFT JOIN sales s ON s.Emp_ID=e.Emp_ID AND s.Status<>'Cancelled'
LEFT JOIN products p ON p.Product_ID=s.Product_ID
GROUP BY e.Emp_ID, e.Emp_Name, e.Target
ORDER BY Total_Sales DESC;

-- 3. Sales by region
SELECT e.Region, SUM(s.Qty*p.Unit_Price) AS Total_Sales
FROM sales s
JOIN employees e ON s.Emp_ID=e.Emp_ID
JOIN products p ON s.Product_ID=p.Product_ID
WHERE s.Status<>'Cancelled'
GROUP BY e.Region;
