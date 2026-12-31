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




select s.s_sampleid,
s.samplestatus,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,

case 
	when spi.limitlabel is not null  
		then spi.limitlabel
	when spl.operator1='In'
		then spl.value1
	when spl.operator1='Not In'
		then concat('Not ', spl.value1)
	when spl.operator1 is not null and spl.operator2 is null
		then concat(spl.operator1, ' ', spl.value1)
	when spl.operator2 is not null and spl.operator1 is null
		then concat(spl.operator2, ' ', spl.value2)
	else
		concat(spl.operator1, spl.value1, ' inbetween ', spl.operator2, spl.value2)
end 
limitlabel,

sdi.displayvalue Result,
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

inner join speclimittype sll
on sll.specid = spl.specid
and sll.limittypesequence = spl.limittypesequence
and sll.specversionid = spl.specversionid
and sll.limittypeid in ('InSpec', 'Lower OutOfSpec')

where s_sampleid='S-240613-00010'
and concat(sp.specid, ' v.', sp.specversionid)='Spec1Mod v.1'
and spl.operator1 is not NULL 
and spl.value1 is not NULL
--and samplestatus <> 'Initial'

select * from specparamlimits where specid='Spec1Mod'
select * from speclimittype where specid='Spec1Mod'


select sp.specid,  sp.specversionid ,sp.notes from spec sp 
where concat(sp.specid, ' v.', sp.specversionid)='Spec1Mod v.1'


select * from sdidata;
select * from spec
select * from sdidataitem



select distinct spc.specid,  
spc.specversionid, spc.notes 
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

inner join spec spc
on spc.specid=sp.specid
and spc.specversionid = sp.specversionid

where s_sampleid='S-240613-00010'
and concat(sp.specid, ' v.', sp.specversionid)='Spec1Mod v.1'

select * from sdispec


select * from s_sample;
select * from sdidata;
select * from sdidataitem


select * from s_sample s 
left join sdidata sd 
on sd.sdcid='Sample'
and sd.keyid1=s.s_sampleid



