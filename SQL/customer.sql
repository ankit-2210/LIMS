select u_patientrequests3id, status, createdt, completeddate, totalcost 
from u_patientrequests3 where patient='[keyid1]'


select * from u_grocery

select * from u_customerbuy
select u_customerbuyid, itembuyname, itemname from u_productdetails as p join u_grocery as g on p.itembuyname=g.u_groceryid;

select * from  u_productdetails;

select patient from u_patientrequests3

select * from u_customer
