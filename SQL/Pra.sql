


select s.s_sampleid,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
concat(sdi.displayvalue, ' ', sdi.displayunits) Result,
concat(spl.operator1, spl.value1, ' ', spl.operator2, spl.value2) spec_limit,
spp.limittypeid,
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

where s_sampleid in ('S-240329-00001');


select * from sdidata;  /* Combination of Parameter Lists and Sample */
select * from sdiworkitem   /* Combination of Test Method and Sample */
select * from sdidataitem  /* Combination of Paramter and Sample */


select * from sdispec;
select * from sdidataitemspec /* Combination of Paramter Limits of Specification and Sample */


select * from specparamitems  /* details of specification   */

select * from specparamlimits

select * from speclimittype   /* limit types of specification */


select * from sdispec where sdcid='Sample' and keyid1='S-240329-00001'
select * from sdidataitemspec where sdcid='Sample' and keyid1='S-240329-00001'

select * from specparamitems where specid='sample_spec' and specversionid='1'
select * from specparamlimits where specid='sample_spec' and specversionid='1'  /* 6 records */
select * from  speclimittype  where specid='sample_spec' and specversionid='1'  /* 3 records - limit type of a specification */





select * from reagentlot where reagentlotid='RL-0000002'

select * from trackitem where linkkeyid1='RL-0000002'

select * from ContainerType  

select r.reagentlotid, 
CONCAT(CONVERT(int, r.amountinitial), ' ', r.amountinitialunits) amountinitial, 
t.trackitemid, 
t.containertypeid, 
CONCAT(CONVERT(int,c.sizevalue),' ', c.sizeunits) actualqty,
CONCAT(CONVERT(int, t.qtycurrent), ' ', t.qtyunits) currentqty,
Format(t.expirydt, 'dd MMM yyyy') expiryDate
from reagentlot as r 
join trackitem as t 
on t.linksdcid='LV_ReagentLot' 
and t.linkkeyid1=r.reagentlotid 
join ContainerType as c 
on c.containertypeid=t.containertypeid
where r.reagentlotid in ('TI-0000096', 'TI-0000097') or t.trackitemid in ('TI-0000096', 'TI-0000097')









select reagentlot.reagentlotid, 
CONCAT(CONVERT(int, reagentlot.amountinitial), ' ', reagentlot.amountinitialunits) amountinitial, 
t.trackitemid, 
t.containertypeid, 
CONCAT(CONVERT(int,c.sizevalue),' ', c.sizeunits) actualqty,
CONCAT(CONVERT(int, t.qtycurrent), ' ', t.qtyunits) currentqty,
Format(t.expirydt, 'dd MMM yyyy') expiryDate
from reagentlot 
join trackitem as t 
on t.linksdcid='LV_ReagentLot' 
and t.linkkeyid1=reagentlot.reagentlotid 
join ContainerType as c 
on c.containertypeid=t.containertypeid
where reagentlot.reagentlotid in ('RL-0000002')



select reagentlot.reagentlotid,
CONCAT(CONVERT(int, reagentlot.amountinitial), ' ', reagentlot.amountinitialunits) amountinitial,
t.trackitemid,
t.containertypeid,
CONCAT(CONVERT(int,c.sizevalue),' ', c.sizeunits) actualqty,
CONCAT(CONVERT(int, t.qtycurrent), ' ', t.qtyunits) currentqty,
Format(t.expirydt, 'dd MMM yyyy') expiryDate from reagentlot join trackitem as t
on t.linksdcid='LV_ReagentLot'
and t.linkkeyid1=reagentlot.reagentlotid
join ContainerType as c
on c.containertypeid=t.containertypeid where reagentlot.reagentlotid in ('RL-0000002')
