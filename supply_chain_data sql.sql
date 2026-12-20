USE project_supply_chain_data;
SHOW TABLES;
DESCRIBE supply_chain_data;

SELECT COUNT(*) AS total_rows
FROM supply_chain_data;

SELECT
  COUNT(*) AS total_rows,
  SUM(`Product type` IS NULL OR TRIM(`Product type`) = '') AS missing_product_type,
  SUM(SKU IS NULL OR TRIM(SKU) = '') AS missing_sku,
  SUM(Price IS NULL) AS missing_price,
  SUM(Availability IS NULL) AS missing_availability,
  SUM(`Number of products sold` IS NULL) AS missing_products_sold,
  SUM(`Revenue generated` IS NULL) AS missing_revenue,
  SUM(`Customer demographics` IS NULL OR TRIM(`Customer demographics`) = '') AS missing_demographics,
  SUM(`Stock levels` IS NULL) AS missing_stock_levels,
  SUM(`Lead times` IS NULL) AS missing_lead_times,
  SUM(`Order quantities` IS NULL) AS missing_order_quantities,
  SUM(`Shipping times` IS NULL) AS missing_shipping_times,
  SUM(`Shipping carriers` IS NULL OR TRIM(`Shipping carriers`) = '') AS missing_shipping_carriers,
  SUM(`Shipping costs` IS NULL) AS missing_shipping_costs,
  SUM(`Supplier name` IS NULL OR TRIM(`Supplier name`) = '') AS missing_supplier,
  SUM(Location IS NULL OR TRIM(Location) = '') AS missing_location,
  SUM(`Lead time` IS NULL) AS missing_lead_time,
  SUM(`Production volumes` IS NULL) AS missing_production_volumes,
  SUM(`Manufacturing lead time` IS NULL) AS missing_manufacturing_lead_time,
  SUM(`Manufacturing costs` IS NULL) AS missing_manufacturing_costs,
  SUM(`Inspection results` IS NULL OR TRIM(`Inspection results`) = '') AS missing_inspection_results,
  SUM(`Defect rates` IS NULL) AS missing_defect_rates,
  SUM(`Transportation modes` IS NULL OR TRIM(`Transportation modes`) = '') AS missing_transportation_modes,
  SUM(Routes IS NULL OR TRIM(Routes) = '') AS missing_routes,
  SUM(Costs IS NULL) AS missing_costs
FROM supply_chain_data;SELECT
  COUNT(*) AS total_rows,
  SUM(`Product type` IS NULL OR TRIM(`Product type`) = '') AS missing_product_type,
  SUM(SKU IS NULL OR TRIM(SKU) = '') AS missing_sku,
  SUM(Price IS NULL) AS missing_price,
  SUM(Availability IS NULL) AS missing_availability,
  SUM(`Number of products sold` IS NULL) AS missing_products_sold,
  SUM(`Revenue generated` IS NULL) AS missing_revenue,
  SUM(`Customer demographics` IS NULL OR TRIM(`Customer demographics`) = '') AS missing_demographics,
  SUM(`Stock levels` IS NULL) AS missing_stock_levels,
  SUM(`Lead times` IS NULL) AS missing_lead_times,
  SUM(`Order quantities` IS NULL) AS missing_order_quantities,
  SUM(`Shipping times` IS NULL) AS missing_shipping_times,
  SUM(`Shipping carriers` IS NULL OR TRIM(`Shipping carriers`) = '') AS missing_shipping_carriers,
  SUM(`Shipping costs` IS NULL) AS missing_shipping_costs,
  SUM(`Supplier name` IS NULL OR TRIM(`Supplier name`) = '') AS missing_supplier,
  SUM(Location IS NULL OR TRIM(Location) = '') AS missing_location,
  SUM(`Lead time` IS NULL) AS missing_lead_time,
  SUM(`Production volumes` IS NULL) AS missing_production_volumes,
  SUM(`Manufacturing lead time` IS NULL) AS missing_manufacturing_lead_time,
  SUM(`Manufacturing costs` IS NULL) AS missing_manufacturing_costs,
  SUM(`Inspection results` IS NULL OR TRIM(`Inspection results`) = '') AS missing_inspection_results,
  SUM(`Defect rates` IS NULL) AS missing_defect_rates,
  SUM(`Transportation modes` IS NULL OR TRIM(`Transportation modes`) = '') AS missing_transportation_modes,
  SUM(Routes IS NULL OR TRIM(Routes) = '') AS missing_routes,
  SUM(Costs IS NULL) AS missing_costs
FROM supply_chain_data;

SELECT SKU, COUNT(*) AS occurrences
FROM supply_chain_data
GROUP BY SKU
HAVING COUNT(*) > 1;

SELECT
    `Product type`,
    COUNT(*) AS sku_count,
    SUM(`Number of products sold`) AS products_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(Price), 2) AS average_price,
    ROUND(AVG(`Stock levels`), 2) AS average_stock,
    ROUND(AVG(`Lead times`), 2) AS average_lead_times,
    ROUND(AVG(`Shipping times`), 2) AS average_shipping_times,
    ROUND(AVG(`Defect rates`), 4) AS average_defect_rate
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY total_revenue DESC;

SELECT
    `Supplier name`,
    COUNT(*) AS sku_count,
    SUM(`Number of products sold`) AS products_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Lead times`), 2) AS avg_lead_times,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(AVG(`Defect rates`), 4) AS avg_defect_rate
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY total_revenue DESC;

SELECT
    `Shipping carriers`,
    COUNT(*) AS sku_count,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_time,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Defect rates`), 4) AS avg_defect_rate
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY avg_shipping_time;

SELECT
    `Transportation modes`,
    COUNT(*) AS sku_count,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_time,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(AVG(Costs), 2) AS avg_route_cost,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Defect rates`), 4) AS avg_defect_rate
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY avg_shipping_time;

SELECT
    `Inspection results`,
    COUNT(*) AS sku_count,
    ROUND(AVG(`Defect rates`), 4) AS avg_defect_rate,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost,
    ROUND(AVG(`Manufacturing lead time`), 2) AS avg_manufacturing_lead_time,
    ROUND(SUM(`Number of products sold`), 0) AS products_sold
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY avg_defect_rate;

SELECT
    `Product type`,
    ROUND(AVG(Availability), 2) AS avg_availability,
    ROUND(AVG(`Stock levels`), 2) AS avg_stock,
    ROUND(AVG(`Order quantities`), 2) AS avg_order_quantity,
    ROUND(AVG(`Production volumes`), 2) AS avg_production_volume,
    SUM(`Number of products sold`) AS products_sold
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY products_sold DESC;

SELECT
    Location AS supplier_location,
    COUNT(*) AS sku_count,
    SUM(`Number of products sold`) AS products_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Lead times`), 2) AS avg_lead_times,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_times,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(AVG(`Defect rates`), 4) AS avg_defect_rate
FROM supply_chain_data
GROUP BY Location
ORDER BY total_revenue DESC;

SELECT
    Routes,
    COUNT(*) AS sku_count,
    ROUND(AVG(Costs), 2) AS avg_route_cost,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_time,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue
FROM supply_chain_data
GROUP BY Routes
ORDER BY avg_route_cost;

SELECT
    COUNT(*) AS sku_count,
    SUM(`Number of products sold`) AS total_products_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(Availability), 2) AS avg_availability,
    ROUND(AVG(`Stock levels`), 2) AS avg_stock,
    ROUND(AVG(`Lead times`), 2) AS avg_supplier_lead_time,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_time,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost,
    ROUND(AVG(`Defect rates`), 4) AS avg_defect_rate
FROM supply_chain_data;

SELECT *
FROM supply_chain_data;