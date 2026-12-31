

declare @rows as int=0;
select @rows=@rows+1 from 
s_sample as s 
left join s_batch as b 
on s.batchid=b.s_batchid 
left join sdidata sdi 
on sdi.keyid1=s.s_sampleid 
where s_batchid in ('B-26042024-00027');

select @rows, s.s_sampleid, GETDATE(),
b.s_batchid, 
b.batchstatus,
b.batchdesc,
p.s_productid, 
p.productdesc,
s.receiveddt
from s_sample as s 
left join s_batch as b 
on s.batchid=b.s_batchid 
left join s_product as p 
on s.productid=p.s_productid 
and s.productversionid=p.s_productversionid 
left join sysuser sy 
on sy.sysuserid=s.reviewedby 
left join sdidata sdi 
on sdi.keyid1=s.s_sampleid 
where s_batchid in ('B-26042024-00027');




select * from s_batch  where s_batchid in ('B-22042024-00021');
select * from s_product where s_productid in ('Atta');



select s_sampleid, s_requestid, s_productid, r.purpose, p.strength,
p.materialid, s.reviewdisposition, s.reviewdisposition, s.reviewremarks, 
s.revieweddt, sy.sysuserdesc, sdi.s_datasetstatus
from s_sample as s left join s_request as r on s.requestid=r.s_requestid
left join s_product as p on s.productid=p.s_productid and s.productversionid=p.s_productversionid 
left join sysuser sy on sy.sysuserid=s.reviewedby
left join sdidata sdi on sdi.keyid1=s.s_sampleid where r.s_requestid in ('R-20240419-00004');



select s.s_sampleid,
ROW_NUMBER()over(order by workitemid) item, s.samplestatus, sdw.workitemid, sd.paramlistid,
sdi.paramid, sdi.displayvalue, sdi.displayunits, sp.specid, sp.specversionid,
concat(spl.operator1, spl.value1, ' ', spl.operator2, spl.value2) spec_limit,
slt.limittypeid, sppt.reportflag, spp.condition

from s_sample s 
left join sdidata sd on sd.sdcid='Sample' and sd.keyid1=s.s_sampleid

left join sdiworkitem sdw on sdw.sdcid=sd.sdcid and sdw.keyid1 = sd.keyid1 
and sdw.workitemid = sd.sourceworkitemid and sdw.workiteminstance = sd.sourceworkiteminstance

left join sdidataitem sdi on sd.sdcid= sdi.sdcid and sd.keyid1 = sdi.keyid1 
and sd.keyid2 = sdi.keyid2 and sd.keyid3 = sdi.keyid3 and sd.paramlistid = sdi.paramlistid 
and sd.paramlistversionid = sdi.paramlistversionid and sd.variantid = sdi.variantid 
and sd.dataset = sdi.dataset  

left join sdispec sp on sdi.sdcid= sp.sdcid
and sdi.keyid1 = sp.keyid1 and sdi.keyid2 = sp.keyid2 and sdi.keyid3 = sp.keyid3

left join sdidataitemspec spp on sdi.sdcid= spp.sdcid
and sdi.keyid1 = spp.keyid1 and sdi.keyid2 = spp.keyid2 and sdi.keyid3 = spp.keyid3
and sdi.paramlistid = spp.paramlistid and sdi.paramlistversionid = spp.paramlistversionid
and sdi.variantid = spp.variantid and sdi.dataset = spp.dataset and sdi.paramid = spp.paramid 
and sdi.paramtype = spp.paramtype and sdi.replicateid = spp.replicateid and sp.specid = spp.specid
and sp.specversionid = spp.specversionid

left join specparamitems sppt on spp.specid= sppt.specid
and spp.specversionid = sppt.specversionid and spp.paramlistid = sppt.paramlistid 
and spp.paramlistversionid = sppt.paramlistversionid and spp.variantid = sppt.variantid
and spp.paramid = sppt.paramid and spp.paramtype = sppt.paramtype
and sppt.reportflag='Y'

left join specparamlimits spl 
on sppt.specid= spl.specid and sppt.specversionid = spl.specversionid and sppt.paramlistid = spl.paramlistid 
and sppt.paramlistversionid = spl.paramlistversionid and sppt.paramtype=spl.paramtype 
and sppt.variantid = spl.variantid and sppt.paramid = spl.paramid and sppt.paramtype = spl.paramtype

left join speclimittype slt on spl.specid = slt.specid and spl.specversionid = slt.specversionid
and spl.limittypesequence = slt.limittypesequence 

where s_sampleid='S-240422-00024'


select * from s_sample where s_sampleid='S-240422-00026'
select * from sdidataitemspec where specid='Spec1Mod' and keyid1='S-240422-00024';



select s.s_sampleid,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
concat(sdi.displayvalue, ' ', sdi.displayunits) Result,
concat(spl.operator1, spl.value1, ' ', spl.operator2, spl.value2) spec_limit,
spp.limittypeid,
sppt.limitlabel,
spp.condition

from s_sample s 
left join sdidata sd 
on sd.sdcid='Sample'
and sd.keyid1=s.s_sampleid

left join sdiworkitem sdw 
on sdw.sdcid=sd.sdcid
and sdw.keyid1 = sd.keyid1 
and sdw.workitemid = sd.sourceworkitemid
and sdw.workiteminstance = sd.sourceworkiteminstance

left join sdidataitem sdi 
on sd.sdcid= sdi.sdcid
and sd.keyid1 = sdi.keyid1 
and sd.keyid2 = sdi.keyid2 
and sd.keyid3 = sdi.keyid3
and sd.paramlistid = sdi.paramlistid 
and sd.paramlistversionid = sdi.paramlistversionid
and sd.variantid = sdi.variantid 
and sd.dataset = sdi.dataset  

left join sdispec sp  
on  sdi.sdcid= sp.sdcid
and sdi.keyid1 = sp.keyid1 
and sdi.keyid2 = sp.keyid2 
and sdi.keyid3 = sp.keyid3

left join sdidataitemspec spp 
on sdi.sdcid= spp.sdcid
and sdi.keyid1 = spp.keyid1 
and sdi.keyid2 = spp.keyid2 
and sdi.keyid3 = spp.keyid3
and sdi.paramlistid = spp.paramlistid 
and sdi.paramlistversionid = spp.paramlistversionid
and sdi.variantid = spp.variantid 
and sdi.dataset = spp.dataset
and sdi.paramid = spp.paramid
and sdi.paramtype = spp.paramtype
and sdi.replicateid = spp.replicateid
and sp.specid = spp.specid
and sp.specversionid = spp.specversionid

left join specparamitems sppt 
on spp.specid= sppt.specid
and spp.specversionid = sppt.specversionid
and spp.paramlistid = sppt.paramlistid 
and spp.paramlistversionid = sppt.paramlistversionid
and spp.variantid = sppt.variantid
and spp.paramid = sppt.paramid
and spp.paramtype = sppt.paramtype
and sppt.reportflag='Y'

inner join specparamlimits spl 
on sppt.specid= spl.specid
and sppt.specversionid = spl.specversionid
and sppt.paramlistid = spl.paramlistid 
and sppt.paramlistversionid = spl.paramlistversionid
and sppt.paramtype=spl.paramtype 
and sppt.variantid = spl.variantid 
and sppt.paramid = spl.paramid
and sppt.paramtype = spl.paramtype

inner join speclimittype slt
on spl.specid = slt.specid
and spl.specversionid = slt.specversionid
and spl.limittypesequence = slt.limittypesequence
and slt.limittypeid='InSpec'


where s_sampleid ='S-240422-00024'






select s.s_sampleid,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
spi.limitlabel,
concat(sdi.displayvalue, ' ', sdi.displayunits) Result,
sdis.condition

from s_sample s 
left join sdidata sd 
on sd.sdcid='Sample'
and sd.keyid1=s.s_sampleid

left join sdiworkitem sdw 
on sdw.sdcid=sd.sdcid
and sdw.keyid1 = sd.keyid1 
and sdw.workitemid = sd.sourceworkitemid
and sdw.workiteminstance = sd.sourceworkiteminstance

left join sdidataitem sdi 
on sd.sdcid= sdi.sdcid
and sd.keyid1 = sdi.keyid1 
and sd.keyid2 = sdi.keyid2 
and sd.keyid3 = sdi.keyid3
and sd.paramlistid = sdi.paramlistid 
and sd.paramlistversionid = sdi.paramlistversionid
and sd.variantid = sdi.variantid 
and sd.dataset = sdi.dataset  

left join sdispec sp  
on  sdi.sdcid= sp.sdcid
and sdi.keyid1 = sp.keyid1 
and sdi.keyid2 = sp.keyid2 
and sdi.keyid3 = sp.keyid3

left join sdidataitemspec sdis
on sdis.sdcid= sdi.sdcid
and sdis.keyid1 = sdi.keyid1 
and sdis.keyid2 = sdi.keyid2 
and sdis.keyid3 = sdi.keyid3
and sdis.paramlistid = sdi.paramlistid 
and sdis.paramlistversionid = sdi.paramlistversionid
and sdis.variantid = sdi.variantid 
and sdis.dataset = sdi.dataset
and sdis.paramid = sdi.paramid
and sdis.paramtype = sdi.paramtype
and sdis.replicateid = sdi.replicateid
and sdis.specid = sp.specid
and sdis.specversionid = sp.specversionid

left join specparamitems spi 
on spi.specid= sdis.specid
and spi.specversionid = sdis.specversionid
and spi.paramlistid = sdis.paramlistid 
and spi.paramlistversionid = sdis.paramlistversionid
and spi.variantid = sdis.variantid
and spi.paramid = sdis.paramid
and spi.paramtype = sdis.paramtype
and spi.reportflag='Y'


where s_sampleid in ('S-240426-000017',
'S-240426-00018',
'S-240426-00019',
'S-240426-00020',
'S-240426-00021',
'S-240426-00022',
'S-240426-00023',
'S-240426-00024')




select s.s_sampleid,
s.sampledesc,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
s.samplestatus,
sp.specid

from s_sample s 
left join sdidata sd 
on sd.sdcid='Sample'
and sd.keyid1=s.s_sampleid

left join sdiworkitem sdw 
on sdw.sdcid=sd.sdcid
and sdw.keyid1 = sd.keyid1 
and sdw.workitemid = sd.sourceworkitemid
and sdw.workiteminstance = sd.sourceworkiteminstance

left join sdidataitem sdi 
on sd.sdcid= sdi.sdcid
and sd.keyid1 = sdi.keyid1 
and sd.keyid2 = sdi.keyid2 
and sd.keyid3 = sdi.keyid3
and sd.paramlistid = sdi.paramlistid 
and sd.paramlistversionid = sdi.paramlistversionid
and sd.variantid = sdi.variantid 
and sd.dataset = sdi.dataset  

left join sdispec sp  
on  sdi.sdcid= sp.sdcid
and sdi.keyid1 = sp.keyid1 
and sdi.keyid2 = sp.keyid2 
and sdi.keyid3 = sp.keyid3

where s_sampleid='S-240426-00023';

