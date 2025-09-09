create database mybankdb;
use mybankdb;
select*from customers;
select*from accounts;
select*from transactions;
select*from loans;
select*from creditcards;
select*from branches;
select*from atms;
select count(*)as totalcustomers from customers;
select count(*)as totalaccounts from accounts;
select sum(amount)as totalloansamount from loans;
select sum(creditlimit)as totalcreditlimit from creditcards;
select*from accounts where status='active';
select*from transactions where transactiondate>'2023-01-15';
select*from loans where interestrate>5.0;
select*from creditcards where balance  > creditlimit;
select c.customerid,c.name,c.age,a.accountnumber,a.accounttype,a.balance
from customers c 
join accounts a on c.customerid=a.customerid;
select t.transactionid,t.transactiondate,t.amount,t.type,t.description,a.accountnumber,a.accounttype,c.name as customername
from transactions t
join accounts a on t.accountnumber=a.accountnumber
join customers c on a.customerid=c.customerid;
select c.name,l.amount as loanamount
from customers c
join loans l on c.customerid=l.customerid
order by l.amount desc
limit 10;
set sql_safe_updates=0;
delete from accounts
where status='inactive';
select c.customerid,c.name,count(a.accountnumber)as numaccounts
from customers c
join accounts a on c.customerid=a.customerid
group by c.customerid,c.name
having count(a.accountnumber)>1;
select substring(name,1,3) as firstthreecharactersofname
from customers;
select
substring_index(name,' ',1) as firstname,
substring_index(name,' ',-1) as lastname
from customers;
select*from customers
where mod(customerid,2)<>0;
select distinct amount
from loans l1
where 5=(
select count(distinct amount)
from loans l2
where l2.amount>=l1.amount
);
select max(amount)as secondhighestloan
from loans
where amount<(
select max(amount)
from loans
);
select customerid
from accounts
where status='inactive';
select*
from customers
limit 1;
select now() as currentdatetime;
create table customersclone like customers;
insert into customersclone select * from customers;
select customerid,
datediff(enddate,curdate()) as DaysRemaining 
from loans
where EndDate > Curdate();
select accountnumber,max(transactiondate) as latesttransactiondate
from transactions
group by accountnumber;
select avg(age) as averageage
from customers;
select accountnumber,balance
from accounts
where balance < 25000
and opendate <='2022-01-01';
select * from loans
where enddate >=curdate()
and status='Active';
select accountnumber,sum(amount) as totalamount
from transactions
where month(transactiondate)=6
and year(transactiondate)=2023
group by accountnumber;
select customerid,avg(balance) as averagecreditcardbalance
from creditcards
group by customerid;
select location,count(*) as numberofinactiveatms
from atms
where status='out of service'
group by location;
select name,age,
case when age<30 then 'below 30'
when age between 30 and 60 then '30 to 60'
else 'above 60'
end as age_group
from customers;






