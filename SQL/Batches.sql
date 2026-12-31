


select distinct s.s_sampleid, 
s.samplestatus,
b.s_batchid, 
b.batchtype,
b.batchstatus,
b.batchdesc,
b.prodvariantlotreference,
b.releaseddt,
p.s_productid, 
p.productdesc,
b.manufacturedt,
b.expirydt,
b.batchstatus, 
s.revieweddt,
sp.specid
from s_sample as s left join s_batch as b 
on s.batchid=b.s_batchid 
left join s_product as p 
on s.productid=p.s_productid 
and s.productversionid=p.s_productversionid 
left join sdidata sdi 
on sdi.keyid1=s.s_sampleid
and sdi.sdcid='Sample'
inner join sdispec sp  
on  sdi.sdcid= sp.sdcid
and sdi.keyid1 = sp.keyid1 
and sdi.keyid2 = sp.keyid2 
and sdi.keyid3 = sp.keyid3

where s_batchid in ('B-13062024-00033') 
and concat(sp.specid, ' v.', sp.specversionid)='Spec1Mod v.1';


select prodvariantlotreference from s_batch where s_batchid in ('B-11062024-00031') ;

select distinct Concat(sd.specid, ' v.', sd.specversionid) as specid from s_sample s 
inner join v_specdetails sd ON sd.keyid1 = s.s_sampleid 
where s.batchid in ('B-11062024-00031');

select distinct concat(sp.specid, ' v.', sp.specversionid) as specid  from s_sample as s left join s_batch as b on s.batchid=b.s_batchid left join sdidata sdi on sdi.keyid1=s.s_sampleid and sdi.sdcid='Sample' inner join sdispec sp  on sdi.sdcid= sp.sdcid and sdi.keyid1 = sp.keyid1 and sdi.keyid2 = sp.keyid2 and sdi.keyid3 = sp.keyid3 where s_batchid in ('[keyid1]');


select distinct sp.specid from s_sample as s 
left join s_batch as b 
on s.batchid=b.s_batchid 
left join sdidata sdi 
on sdi.keyid1=s.s_sampleid 
and sdi.sdcid='Sample' 
inner join sdispec sp  
on sdi.sdcid= sp.sdcid 
and sdi.keyid1 = sp.keyid1 
and sdi.keyid2 = sp.keyid2
and sdi.keyid3 = sp.keyid3 
where s_batchid in ('B-11062024-00031');


select * from s_product

select * from v_specdetails

select sd.specid from s_sample s inner join v_specdetails sd ON sd.keyid1 = s.s_sampleid where s.batchid in ('B-11062024-00031');




select s.s_sampleid,
s.samplestatus,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
spi.limitlabel,
concat(sdi.displayvalue, ' ', sdi.displayunits) Result,
concat(spl.operator1, spl.value1, ' ', spl.operator2, spl.value2) Limit,
spl.operator1,
spl.operator2,

spl.value1,
spl.value2,
sdis.condition,
sp.specid,
p.paramlistdesc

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

inner join paramlist p
on p.paramlistid=sdi.paramlistid
and p.paramlistversionid=sdi.paramlistversionid
and p.variantid=sdi.variantid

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

inner join specparamlimits spl 
on spl.specid= spi.specid
and spl.specversionid = spi.specversionid
and spl.paramlistid = spi.paramlistid 
and spl.paramlistversionid = spi.paramlistversionid
and spl.paramtype=spi.paramtype 
and spl.variantid = spi.variantid 
and spl.paramid = spi.paramid
and spl.paramtype = spi.paramtype

where s_sampleid='S-240613-00007'
and sp.specid='Spec1Mod'
and samplestatus <> 'Initial'
spl.operator1 != 'NULL';

'S-240611-00024'

select * from sdidataitem sdi where sdi.sdcid='Sample'
select * from sdidata sdi where sdi.sdcid='Sample';
select * from sdispec where specid='Spec1Mod';
select * from paramlist where paramlistid='Bacterial Test'






select s.s_sampleid, 
b.s_batchid, 
b.batchtype,
b.releaseddt,
p.s_productid, 
p.productdesc,
p.s_productversionid, 
p.materialid, 
p.strength, 
b.supplieraddressid, 
b.manufactureraddressid, 
b.manufacturedt,
b.expirydt,
b.batchstatus, 
b.batchtype
from s_sample as s left join s_batch as b 
on s.batchid=b.s_batchid 
left join s_product as p 
on s.productid=p.s_productid 
and s.productversionid=p.s_productversionid 
left join sysuser sy 
on sy.sysuserid=s.reviewedby 
left join sdidata sdi 
on sdi.keyid1=s.s_sampleid
where s_batchid in ($P!{SAPPHIRE_KEYID1List})



select sp.specid,  sp.specversionid ,sp.notes from spec sp where concat(sp.specid, ' v.', sp.specversionid)




