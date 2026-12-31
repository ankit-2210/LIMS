


select s.s_sampleid, 
b.s_batchid, 
p.s_productid, 
p.s_productversionid, 
p.materialid, 
p.formulation,
b.batchdt, 
p.strength, 
p.packaging, 
b.batchsize, 
b.batchsizeunits, 
s.reviewdisposition, 
s.reviewremarks, 
sy.sysuserdesc
from s_sample as s left join s_batch as b 
on s.batchid=b.s_batchid 
left join s_product as p 
on s.productid=p.s_productid 
and s.productversionid=p.s_productversionid left join sysuser sy
on sy.sysuserid=s.reviewedby
where s_sampleid='S-230929-00003';

select * from s_sample as s join s_batch as b on s.batchid=b.s_batchid;

select * from s_batch

select productid from s_sample ;

select * from s_product

select sysuserid, sysuserdesc from sysuser

select * from u_customer

select * from s_sample where s_sampleid='S-230929-00003'

select * from s_batchstage

select s_requestid from s_request;

select s.s_sampleid, 
r.s_requestid 
from s_sample s join s_request r
on s.requestid=r.s_requestid
where r.s_requestid in ('R-20230918-00008', 'R-20230918-00009');

'R-20231205-00002', 'R-20230914-00001'





select *
from s_sample s join s_request r
on s.requestid=r.s_requestid join s_product p 
on p.s_productid=s.productid
where r.s_requestid ='R-20230918-00008' and group by s_productid having p.s_productid='Eagles_CrossTab'



select * from s_request

select *  from s_product p join s_sample s on p.s_productid=s.productid group by s.productid

select s_sampleid, s_requestid, s_productid
from s_sample as s left join s_request as r 
on s.requestid=r.s_requestid
left join s_product as p 
on s.productid=p.s_productid 
and s.productversionid=p.s_productversionid left join sysuser sy
on sy.sysuserid=s.reviewedby where r.s_requestid='R-20230918-00008'


select * from s_sample;

select * from sdidata;
select * from sdidataitem;

select sourceworkitemid, it.paramlistid, paramid from sdidata as s
join sdidataitem as it on s.sdidataid=it.sdidataitemid   where keyid1='S-230918-00017'

select distinct
s.s_sampleid, s.samplestatus, sdw.workitemid, sdw.workitemversionid,
sd.paramlistid,sd.paramlistversionid,sd.variantid, sdi.paramid,sdi.paramtype,sdi.displayvalue,
spl.operator1, spl.value1, spl.operator2, spl.value2,
sdi.displayvalue, sdi.displayunits,spp.condition

from s_sample s 
left join sdidata sd on sd.sdcid='Sample'and sd.keyid1=s.s_sampleid
and sd.keyid2='(null)' and sd.keyid3='(null)'
left join sdiworkitem sdw on sdw.sdcid=sd.sdcid
and sdw.keyid1 = sd.keyid1 and sdw.workitemid = sd.sourceworkitemid
and sdw.workiteminstance = sd.sourceworkiteminstance
left join sdidataitem sdi on sd.sdcid= sdi.sdcid
and sd.keyid1 = sdi.keyid1 and sd.keyid2 = sdi.keyid2 and sd.keyid3 = sdi.keyid3
and sd.paramlistid = sdi.paramlistid and sd.paramlistversionid = sdi.paramlistversionid
and sd.variantid = sdi.variantid and sd.dataset = sdi.dataset  

left join sdidataitemspec spp on sdi.sdcid= spp.sdcid
and sdi.keyid1 = spp.keyid1 and sdi.keyid2 = spp.keyid2 and sdi.keyid3 = spp.keyid3
and sdi.paramlistid = spp.paramlistid and sdi.paramlistversionid = spp.paramlistversionid
and sdi.variantid = spp.variantid and sdi.dataset = spp.dataset



left join specparamitems sppt on spp.specid= sppt.specid
and spp.paramlistid = sppt.paramlistid and spp.paramlistversionid = sppt.paramlistversionid
and spp.variantid = sppt.variantid

left join specparamlimits spl on sppt.specid= spl.specid and
spp.paramlistid = spl.paramlistid and spp.paramlistversionid = spl.paramlistversionid
and spp.paramtype=spl.paramtype and spp.variantid = spl.variantid 



left join speclimittype slt on spl.specid= slt.specid and
spl.specversionid=slt.specversionid 

where s_sampleid='S-240320-00003' and slt.limittypeid = 'InSpec'

select * from sdidata
select * from sdidataitem
select * from sdispec
select * from sdidataitemspec
select * from specparamlimits


select * from speclimittype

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
on sdi.sdcid='Sample' 
and sdi.keyid1=s.s_sampleid
where r.s_requestid='R-20240320-00002'


select * from sdidata;

select * from sdispec 





