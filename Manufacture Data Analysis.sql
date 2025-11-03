create database Manufacturing_db;

use manufacturing_db;

select * from manufacturing;

alter table manufacturing
rename column ï»¿Buyer to Buyer;

-- Manufacture Qty

SELECT 
    count(TotalQty) AS Total_Manufactured_Qty
FROM 
    Manufacturing;
    
    
SELECT 
    sum(TotalQty) AS Total_Manufactured_Qty
FROM 
    Manufacturing;
    
-- Rejected Qty 

select count(RejectedQty) as "Total Rejected Qty"
from manufacturing;


select sum(RejectedQty) as "Total Rejected Qty"
from manufacturing;


-- Processed Qty


select count(ProcessedQty) as "Total Processed Qty"
from manufacturing;

select sum(ProcessedQty) as "Total Processed Qty"
from manufacturing;

-- Wastage Qty

select count(RejectedQty) as "Total Waste Qty"
from manufacturing;


select sum(RejectedQty) as "Total Waste Qty"
from manufacturing;


-- Employee Wise Rejected Qty

select EmpName , count(RejectedQty) as 'TotalRejectedQty'
from manufacturing
Group by EmpName
Order by TotalRejectedQty desc;


-- Machine Wise Rejected Qty 

select MachineCode , count(RejectedQty) as 'TotalRejectedQty'
from manufacturing
Group by MachineCode
Order by TotalRejectedQty desc;


-- Production Comparison trend


SELECT
    DocDate,
    SUM(ProducedQty) AS TotalProducedQuantity,
    SUM(RejectedQty) AS TotalRejectedQuantity,
    SUM(ProcessedQty) AS TotalProcessedQuantity
FROM
    Manufacturing
GROUP BY
    DocDate
ORDER BY
    DocDate;


-- Manufacture Vs Rejected

select 
EmpName,
sum(TotalQty) as Total_Manufacture,
sum(RejectedQty) as Total_rejected
from manufacturing
Group by EmpName
order by Total_Manufacture desc ;

-- Department Wise Manufacture Vs Rejected

select DepartmentName , count(RejectedQty) as TotalRejectedQty
from manufacturing
group by DepartmentName
order by TotalRejectedQty desc;
