
----- PROJECT: Banking & Financial Transaction Analysis-----
----- DATABASE: banking_analytics-----

USE banking_analytics;

-- Q1. Find the total number of records in the transactions table.
select count(*) as total_records from transactions;

-- Q2. Find the total number of transactions for each TransactionStatus.
select transactionstatus , count(*) as total_transactions from transactions
group by TransactionStatus;

-- Q3. Calculate the total transaction amount for each TransactionTypeID.
select TransactionTypeID , sum(amount) as total_transacyion_amount from transactions 
group by TransactionTypeID;

-- Q4. Find the average transaction amount for each TransactionStatus.
select TransactionStatus , avg(amount) as transaction_avg_amount from transactions
group by TransactionStatus;

-- Q5. Find the highest and lowest transaction amount in the transactions table.
select max(amount) as maximum_amount , min(amount) as minimum_amount from transactions;

-- Q6. Find the total number of successful transactions for each ChannelID.
select ChannelID , count(TransactionStatus) as Successful_Transaction from transactions
where TransactionStatus = "successful"
group by channelID;

-- Q7. Find the total transaction amount for each month.
select year(TransactionDate) AS transaction_year, month(TransactionDate) as transaction_month , sum(amount) as total_transaction_amount from transactions
group by year(TransactionDate),(TransactionDate)
order by year(TransactionDate) , month(TransactionDate);

-- Q8. Find the total number of transactions for each year.
select year(TransactionDate) as transaction_year , count(*) as total_transactions from transactions 
group by year(TransactionDate)
order by total_transactions desc;

-- Q9. Find the average transaction amount for each ChannelID, but display only those channels whose average transaction amount is greater than 5000.
select ChannelID , avg(amount) as transaction_avg_amount from transactions 
group by ChannelID
having avg(amount)>5000;

-- Q10. Find the top 5 accounts based on their total transaction amount.
select AccountID , sum(amount) as top5_amount_account from transactions
group by AccountID
order by top5_amount_account desc
limit 5 ;   

-- Q11. Find the total transaction amount for each AccountType. 
select a.AccountType , sum(t.amount) as total_transaction_amount from transactions t 
join accounts a 
on a.AccountID=t.AccountID
group by a.AccountType;

-- Q12. Find customers who have made more than 10 transactions.
select c.CustomerID ,c.FirstName, count(t.TransactionID) as transaction_count from transactions t
join accounts a  
on a.AccountID=t.AccountID
join customers c 
on c.CustomerID= a.CustomerID 
group by c.CustomerID , c.FirstName
having count(t.TransactionID)>10;

-- Q13. Find the total successful transaction amount for each transaction type.
select tp.TransactionTypeID , Tp.TypeName , sum(t.amount) as transaction_amount from transactions t
join transaction_types tp 
on tp.TransactionTypeID=t.TransactionTypeID
where t.TransactionStatus = "Successful"
group by tp.TransactionTypeID , tp.TypeName;

-- Q14. Find the top 10 customers based on their total successful transaction amount. Display CustomerID, FirstName and total amount
select c.CustomerID , c.FirstName , sum(t.amount) as total_amount from transactions t
join accounts a 
on a.AccountID = t.AccountID
join customers c 
on c.CustomerID = a.CustomerID
where t.TransactionStatus = "successful"
group by c.CustomerID , c.FirstName
order by total_amount desc
limit 10;

-- Q15. Find the number of transactions and total transaction amount for each BranchName.
select b.BranchName ,count(t.TransactionID) as total_transaction , sum(t.Amount) as total_amount from transactions t
join accounts a 
on a.AccountID=t.AccountID
join branches b 
on b.BranchID=a.BranchID
group by b.BranchName;

-- Q16. Find customers who have never made any transaction.
select c.CustomerID , c.FirstName , t.TransactionID from customers c
left join accounts a 
on c.CustomerID = a.CustomerID
left join transactions t 
on a.AccountID = t.AccountID
where t.TransactionID is null;

-- Q17. Find the top 5 branches based on their total successful transaction amount. Display BranchName and total successful transaction amount.
select b.BranchName , sum(t.amount) as total_successfull_amount from transactions t 
join accounts a 
on a.AccountID = t.AccountID
join branches b 
on b.BranchID=a.BranchID
where t.TransactionStatus = "Successful"
group by b.BranchName
order by total_successfull_amount desc 
limit 5;

-- Q18. Find the total number of customers in each city.
select city , count(*) as total_customer from customers
group by city;

-- Q19. Find the average account balance for each AccountType.
select AccountType , avg(balance) as avg_account_balance from accounts 
group by AccountType;

-- Q20. Find the total number of accounts for each AccountStatus.
select AccountStatus , count(AccountID) as total_account from accounts 
group by AccountStatus;

-- Q21. Find the top 10 customers based on their total account balance. Display CustomerID, FirstName and total balance.
select c.CustomerID , c.FirstName , sum(a.balance) as total_balance from customers c 
join accounts a 
on a.CustomerID=c.CustomerID
group by c.CustomerID , c.FirstName 
order by total_balance desc 
limit 10;

-- Q22. Find the total successful and failed transaction amounts separately for each ChannelID.
select ChannelID,
sum(case when TransactionStatus = 'successful' then Amount else 0 end) as successful_amount,
sum(case when TransactionStatus = 'failed' then Amount else 0 end) as failed_amount
from transactions group by ChannelID;

-- Q23. Find the total number of transactions for each TransactionTypeName.
select tp.TypeName , count(t.TransactionID) as total_transaction from transactions t 
join transaction_types tp
on tp.TransactionTypeID = t.TransactionTypeID
group by tp.TransactionTypeID;

-- Q24. Find customers whose total successful transaction amount is greater than 50000.
select c.FirstName , sum(t.amount) as total_amount from transactions t 
join accounts a 
on a.AccountID = t.AccountID
join customers c 
on c.CustomerID= a.CustomerID
where TransactionStatus = "successful"
group by c.FirstName
having	sum(t.amount) > 50000;

-- Q25. Find the percentage contribution of each ChannelID to the overall successful transaction amount.
select ChannelID , sum(amount) as total_amount,
round(sum(amount)*100/(select sum(amount) from transactions where TransactionStatus = "Successful"),2) as percent_contribution from transactions
where TransactionStatus = "Successful"
group by ChannelID
order by total_amount desc;

-- Q26. Find the monthly successful transaction amount and transaction count.
select date_format(TransactionDate , '%y-%m') as monthly ,
sum(amount) as total_amount,
count(TransactionID) as total_transaction 
from transactions
where TransactionStatus = "Successful" 
group by date_format(TransactionDate , '%y-%m')
order by monthly ;

-- Q27. Find customers who have accounts in more than one AccountType.
select c.FirstName , count(distinct a.AccountType) as total_account_type from accounts a 
join customers c 
on c.CustomerID = a.CustomerID
group by c.FirstName
having count(distinct a.AccountType)>1;

-- Q28. Find the top 5 customers based on their total failed transaction amount.
select c.CustomerID , c.FirstName , sum(t.amount) as total_amount from transactions t 
join accounts a 
on a.AccountID = t.AccountID
join customers c 
on c.CustomerID = a.CustomerID
where TransactionStatus = "Failed"
group by c.CustomerID , c.FirstName 
order by total_amount desc limit 5 ;

-- Q29. Find the percentage of successful, failed and pending transactions out of total transactions.
select
round(sum(case when TransactionStatus = 'Successful' then 1 else 0 end) * 100.0 / count(*), 2) as successful_percentage,
round(sum(case when TransactionStatus = 'Failed' then 1 else 0 end) * 100.0 / count(*), 2) as failed_percentage,
round(sum(case when TransactionStatus = 'Pending' then 1 else 0 end) * 100.0 / count(*), 2) as pending_percentage
from transactions;

-- Q30. Find each branch's average successful transaction amount and total successful transactions.
select b.BranchName , avg(t.amount) as avg_amount , count(t.TransactionID) as total_successful_transaction from transactions t 
join accounts a 
on a.AccountID = t.AccountID
join branches b 
on b.BranchID = a.BranchID
where TransactionStatus = "successful"
group by b.BranchName;

-- Q31. Find accounts whose total successful transaction amount is greater than the average successful transaction amount of all accounts.
with cte1 as (select AccountID, sum(amount) as total_amount 
from transactions
where TransactionStatus = "Successful" 
group by AccountID)
select AccountId , total_amount from cte1
where total_amount >(select avg(total_amount) as avg_amount from cte1);

-- Q32. Find the customer-wise total debit and credit transaction amounts separately.
select c.CustomerID , c.FirstName ,
sum(case when tp.TypeName = "Debit" then t.amount else 0 end) as total_debit_amount ,
sum(case when tp.TypeName = "Credit" then t.amount else 0 end) as total_credit_amount from customers c 
join accounts a 
on a.CustomerID = c.CustomerID
join transactions t
on t.AccountID = a.AccountID
join transaction_types tp
on tp.TransactionTypeID = t.TransactionTypeID
group by c.CustomerID , c.FirstName;

-- Q33. Find the transaction type with the highest successful transaction amount
select tp.TypeName , max(t.amount) as highest_transaction_amount from transactions t 
join transaction_types tp
on tp.TransactionTypeID = t.TransactionTypeID
where TransactionStatus = "successful"
group by tp.TypeName
order by highest_transaction_amount limit 1;

-- Q34. Find the daily successful transaction amount and identify the date with the highest amount.
select date(TransactionDate) as transaction_date,
sum(Amount) as daily_total_amount
from transactions
where TransactionStatus = 'Successful'
group by date(TransactionDate)
order by daily_total_amount desc
limit 1;

-- Q35. Find customers who have not performed any successful transaction
Select c.CustomerID, c.FirstName, c.LastName
from customers c
where not exists (select 1 from accounts a
join transactions t
on a.AccountID = t.AccountID
where a.CustomerID = c.CustomerID
and t.TransactionStatus = 'Successful');

-- Q36. Find the top 3 AccountTypes based on their total successful transaction amount.
select a.AccountType , sum(t.amount) as Total_Successful_Amount from transactions t
join accounts a 
on a.AccountID = t.AccountID
where TransactionStatus = "successful"
group by a.AccountType
order by Total_Successful_Amount desc
limit 3;

-- Q37. Find customers whose total successful transaction amount is higher than the average successful transaction amount of all customers.
with cte1 as (select c.customerID , c.FirstName , sum(t.amount) as total_successful_amount from transactions t 
join accounts a 
on a.AccountID = t.AccountID
join customers c 
on c.CustomerID = a.CustomerID
where t.TransactionStatus = "successful"
group by c.CustomerID , c.FirstName)
select CustomerID , FirstName , total_successful_amount from cte1 
where total_successful_amount>(select avg(total_successful_amount) from cte1);

-- Q38. Find the month-over-month percentage growth in successful transaction amount.
with cte1 as (select 
year(TransactionDate) as trans_year,
month(TransactionDate) as trans_month,
sum(amount) as revenue from transactions
where TransactionStatus= "successful"
group by year(TransactionDate) , month(TransactionDate)
order by trans_year , trans_month),
cte2 as (select trans_year , trans_month , revenue ,
lag(revenue) over(order by trans_year , trans_month) as previous_month_revenue from cte1)
select trans_year, trans_month , revenue , previous_month_revenue , 
round((revenue - previous_month_revenue)*100 / nullif(previous_month_revenue,0) , 2) as growth_percentage from cte2;

-- Q39. Find the top 3 customers in each city based on their total successful transaction amount.
with cte1 as(select  c.City ,c.CustomerID,c.FirstName, sum(t.amount) as total_amount from transactions t 
join accounts a 
on a.AccountID = t.AccountID
join customers c 
on c.CustomerID = a.CustomerID
where TransactionStatus = "successful"
group by c.City , c.CustomerID , c.FirstName ),
cte2 as ( select City , CustomerID , FirstName , total_amount,
row_number() over(order by total_amount desc) as city_rank from cte1 )
select * from cte2 
where city_rank >=3
order by city , city_rank;

-- Q40. Find the percentage of successful transactions for each branch compared to the total successful transactions across all branches.
Select ChannelID,
Date_format(TransactionDate, '%Y-%m') AS transaction_month,
Count(*) AS total_transactions,
Sum(Case when TransactionStatus = 'Failed' then 1 else 0 end) AS failed_transactions,
Round(sum(case when TransactionStatus = 'Failed' then 1 else 0 end) * 100.0 / count(*),2) as failed_transaction_rate
from transactions
group by ChannelID, date_format(TransactionDate, '%Y-%m')
order by transaction_month, ChannelID;

-- Q42. Identify the transaction channel with the highest failure rate and display its total transactions, failed transactions and failure percentage.
SELECT ch.ChannelName, count(t.TransactionID) as total_transactions,
SUM(case when t.TransactionStatus = 'Failed' then 1 else 0 end) as failed_transactions,
round(sum(case when t.TransactionStatus = 'Failed' then 1 else 0 end) * 100.0 / COUNT(t.TransactionID),2) AS failure_percentage
from transactions t
join channels ch
on ch.ChannelID = t.ChannelID
group by ch.ChannelID, ch.ChannelName
order by failure_percentage desc
limit 1;






