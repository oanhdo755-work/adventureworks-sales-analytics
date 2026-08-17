/* 
Manager: It has been 3 years since we implemented the data warehousing. 
Now I want you to analyze the data available from our warehouse and produce any valuable insights 
for the sales & marketing team. We want optimize the revenue. 

Me: I see the goal. I just want to clarify again, what business questions you want to answer?

Manager: To be honest I'm not currently sure what specific questions to ask because I 
don't really grasp  how the company has been performing so far.
Could you prepare me a sales performance dashboard for the past 3 years?

Me: Sure. I will show you overall health metrics like total sales revenue, profit margin, 
annual sales growth, avg. order value and units per order.

Manager: Sounds great. I want to know products are selling well and also how the metrics changes over time.

Me: I see. I will show you sales by categories, subcategories, and products. 
I will also show you how do revenue and profit margin changes monthly.

Manager: Yes. That's what I want to understand first. I hope to filter around years, categories, you name it,
to see a bigger picture.

Me: Understood. I will deliver an interactive dashboard in Power BI for you.

Manager: Thank you, Oanh. That would help a lot. 
*/
create view sales as (
select
	sod.SalesOrderDetailID,
	p.Name as ProductName,
	psc.Name as SubCategory,
	pc.Name as Category,
	sod.UnitPrice,
	sod.OrderQty,
	sod.UnitPriceDiscount,
	sod.LineTotal as LineRevenue,
	p.StandardCost,
	p.StandardCost * sod.OrderQty as LineCost,
	sod.LineTotal - p.StandardCost * sod.OrderQty as LineProfit,
	(sod.LineTotal - p.StandardCost * sod.OrderQty)/sod.LineTotal as ProfitMargin,
	soh.SalesOrderID,
	try_convert(date,soh.OrderDate) as OrderDate,
	datepart(year,soh.OrderDate) as OrderYear,
	datepart(month,soh.OrderDate) as OrderMonth,
	datename(weekday,soh.OrderDate) as OrderWeekDay
from sales.SalesOrderDetail as sod 
left join sales.SalesOrderHeader as soh on soh.SalesOrderID = sod.SalesOrderID
left join Production.Product as p on sod.ProductID = p.ProductID
left join Production.ProductSubcategory as psc on p.ProductSubcategoryID = psc.ProductSubcategoryID
left join Production.ProductCategory as pc on psc.ProductCategoryID = pc.ProductCategoryID
);