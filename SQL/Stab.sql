

select * from study;

select * from s_batch;

select * from s_product;




select * from schedulecondition;
select * from  scheduleplan;
select * from study_scheduleplan where studyid='STY-00022';

select s.studyid, 
s.s_batchid, 
s.s_productid, 
s.containertypeid, 
s.s_manufacturedt, 
s.s_manufacturelocation, 
s.studydesc, 
s.s_purpose, 
s.notes, 
s.s_startdt startdt,
s.completeddt, b.batchsize, b.expirydt, p.strength, 
sc.conditionlabel, sc.orientation
from study_scheduleplan ssp, schedulecondition sc, scheduleplan sp, study s 
left outer join s_batch b on b.s_batchid=s.s_batchid
left outer join s_product p on p.s_productid=s.s_productid where s.studyid=ssp.studyid and 
ssp.scheduleplanid=sp.scheduleplanid and sp.scheduleplanid = sc.scheduleplanid
and s.studyid='STY-00022';


select s.studyid, 
s.s_batchid, 
s.s_productid, 
s.containertypeid, 
s.s_manufacturedt, 
s.s_manufacturelocation, 
s.studydesc, 
s.s_purpose, 
s.notes, 
convert(varchar, getdate(), s.s_startdt) startdt,
s.completeddt,
b.batchsize, 
b.expirydt, 
p.strength, 
sc.conditionlabel, 
sc.orientation
from 
study s inner join study_scheduleplan ssp 
on ssp.studyid=s.studyid
inner join scheduleplan sp 
on ssp.scheduleplanid=sp.scheduleplanid
inner join schedulecondition sc 
on sp.scheduleplanid = sc.scheduleplanid
left join s_batch b 
on b.s_batchid=s.s_batchid
left join s_product p 
on p.s_productid=s.s_productid 
where s.studyid in ('STY-00022')


select * from study where studyid='STY-00022'
select * from s_batch where s_batchid='B-29092023-00009'


select * from study_scheduleplan where studyid='STY-00022'
select * from scheduleplan
select * from schedulecondition






select * from v_stabilitystudy where studyid='STY-00021' and schedulerulelabel='3 Weeks'

select * from trackitem where trackitemid in ( 'TI-0000398', 'TI-0000399', 'TI-0000400', 
'TI-0000401', 'TI-0000402', 'TI-0000403', 'TI-0000404', 'TI-0000405', 'TI-0000406', 'TI-0000407')










select s.s_sampleid,
s.schedulerulelabel,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
spi.limitlabel,
concat(sdi.displayvalue, ' ', sdi.displayunits) Result,
sdis.condition,
concat(spl.operator1, spl.value1, ' ', spl.operator2, spl.value2)
spec_limit

from study st  join s_sample s on st.studyid=s.studyid   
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

left join specparamlimits spl 
on spl.specid= spi.specid
and spl.specversionid = spi.specversionid
and spl.paramlistid = spi.paramlistid 
and spl.paramlistversionid = spi.paramlistversionid
and spl.paramtype=spi.paramtype 
and spl.variantid = spi.variantid 
and spl.paramid = spi.paramid
and spl.paramtype = spi.paramtype

where s.studyid=$P{SAPPHIRE_KEYID1}





















select * from s_batch;
select studyid from s_sample;


select s.s_sampleid,
s.schedulerulelabel,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
spi.limitlabel,
concat(sdi.displayvalue, ' ', sdi.displayunits) Result,
sdis.condition,
concat(spl.operator1, spl.value1, ' ', spl.operator2, spl.value2)
spec_limit

from study st  join s_sample s on st.studyid=s.studyid   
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

left join specparamlimits spl 
on spl.specid= spi.specid
and spl.specversionid = spi.specversionid
and spl.paramlistid = spi.paramlistid 
and spl.paramlistversionid = spi.paramlistversionid
and spl.paramtype=spi.paramtype 
and spl.variantid = spi.variantid 
and spl.paramid = spi.paramid
and spl.paramtype = spi.paramtype

where s.studyid='STY-00022' 






