select * from s_sample where s_sampleid='S-230914-00001';

select * from sdisecuritydepartment;

select * from s_request;


select s_sampleid, 
s_requestid, 
s_productid, 
r.purpose,
p.strength,
p.materialid, 
s.reviewdisposition, 
s.reviewdisposition, 
s.reviewremarks, 
s.revieweddt, 
sy.sysuserdesc,
sdi.s_datasetstatus
from s_sample as s 
left join s_request as r 
on s.requestid=r.s_requestid
left join s_product as p 
on s.productid=p.s_productid 
and s.productversionid=p.s_productversionid 
left join sysuser sy 
on sy.sysuserid=s.reviewedby
left join sdidata sdi 
on sdi.keyid1=s.s_sampleid
where r.s_requestid in ('R-20240320-00002') 

select * from reportevent;

select * from s_sample where s_sampleid='S-230320-00001';




select s_sampleid, 
s_requestid, 
s_productid, 
s_request.requestdesc,
s_request.purpose,
p.strength,
p.materialid, 
s.reviewdisposition, 
s.reviewdisposition, 
s.reviewremarks, 
s.revieweddt, 
sy.sysuserdesc
from s_request
left join s_sample as s
on s.requestid=s_request.s_requestid
left join s_product as p 
on s.productid=p.s_productid 
and s.productversionid=p.s_productversionid 
left join sysuser sy 
on sy.sysuserid=s.reviewedby
where s_request.s_requestid in ('R-20230918-00006') 



select s_sampleid,
s_requestid,
s_productid,
s_request.requestdesc,
s_request.purpose,
p.strength,
p.materialid,
s.reviewdisposition,
s.reviewdisposition,
s.reviewremarks,
s.revieweddt,
sy.sysuserdesc from s_request left join s_sample as s
on s.requestid=s_request.s_requestid
left join s_product as p
on s.productid=p.s_productid
and s.productversionid=p.s_productversionid
left join sysuser sy
on sy.sysuserid=s.reviewedby where s_request.s_requestid in ('R-20230918-00006')