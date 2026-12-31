select distinct
s.s_sampleid, 
s.samplestatus, 
sdw.workitemid, 
sdw.workitemversionid,
sd.paramlistid,
sd.paramlistversionid, 
sd.variantid, 
sdi.paramid,
sdi.paramtype,
sdi.displayvalue,
spl.operator1, 
spl.value1, 
spl.operator2, 
spl.value2,
sdi.displayvalue, sdi.displayunits,spp.condition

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

left join specparamlimits spl 
on spp.specid= spl.specid
and spp.paramlistid = spl.paramlistid 
and spp.paramlistversionid = spl.paramlistversionid
and spp.paramtype=spl.paramtype 
and spp.variantid = spl.variantid 

left join speclimittype slt 
on spl.specid= slt.specid 
and spl.specversionid=slt.specversionid 


left join specparamitems sppt 
on spp.specid= sppt.specid
and spp.paramlistid = sppt.paramlistid 
and spp.paramlistversionid = sppt.paramlistversionid
and spp.variantid = sppt.variantid

where s_sampleid='S-240320-00003'  and slt.limittypeid = 'InSpec'



select s.s_sampleid,
ROW_NUMBER()over(order by workitemid) Row,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
sdi.displayvalue,
sdi.displayunits,
si.specid,
si.specversionid,
concat(spl.operator1, spl.value1, ' ', spl.operator2, spl.value2) spec_limit,
slt.limittypeid,
spt.reportflag,
sdp.condition
 
from s_sample s
 
left join sdidata sd
on sd.sdcid='Sample'
and sd.keyid1=s.s_sampleid
 

left join sdiworkitem sdw
on sdw.sdcid=sd.sdcid
and sdw.keyid1 = sd.keyid1
and sdw.keyid2 = sd.keyid2
and sdw.keyid3 = sd.keyid3
and sdw.workitemid = sd.sourceworkitemid
and sdw.workiteminstance = sd.sourceworkiteminstance
inner join sdidataitem sdi
on sdw.sdcid= sdi.sdcid
and sdw.keyid1 = sdi.keyid1
and sdw.keyid2 = sdi.keyid2
and sdw.keyid3 = sdi.keyid3
and sd.paramlistid = sdi.paramlistid
and sd.paramlistversionid = sdi.paramlistversionid
and sd.variantid = sdi.variantid
and sd.dataset = sdi.dataset

 
left join sdispec si
on si.sdcid=sdi.sdcid
and si.keyid1=sdi.keyid1
and si.keyid2=sdi.keyid2
and si.keyid3=sdi.keyid3
 
left join sdidataitemspec sdp
on sdp.sdcid=sdi.sdcid
and sdp.keyid1=sdi.keyid1
and sdp.keyid2=sdi.keyid2
and sdp.keyid3 = sdi.keyid3
and sdp.paramlistid=sdi.paramlistid
and sdp.paramlistversionid=sdi.paramlistversionid
and sdp.variantid=sdi.variantid
and sdp.dataset=sdi.dataset
and sdp.paramid=sdi.paramid
and sdp.paramtype= sdi.paramtype
and sdp.replicateid= sdi.replicateid
and sdp.specid=si.specid
and sdp.specversionid=si.specversionid
 
inner join specparamlimits spl 
on spl.specid=sdp.specid
and spl.specversionid=sdp.specversionid
and spl.paramlistid=sdp.paramlistid 
and spl.paramlistversionid=sdp.paramlistversionid 
and spl.variantid=sdp.variantid
and spl.paramid=sdp.paramid
and spl.paramtype= sdp.paramtype
 
inner join speclimittype slt
on slt.specid=spl.specid
and slt.specversionid=spl.specversionid
and slt.limittypesequence=spl.limittypesequence
and slt.limittypeid='InSpec'
 
left join specparamitems spt
on spt.specid=spl.specid
and spt.specversionid=spl.specversionid
and spt.paramlistid=spl.paramlistid
and spt.paramlistversionid=spl.paramlistversionid
and spt.variantid=spl.variantid
and spt.paramid=spl.paramid
and spt.paramtype=spl.paramtype
and spt.reportflag='Y'
 
 where s_sampleid ='S-240320-00001'



select s.s_sampleid,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
concat(sdi.displayvalue, ' ', sdi.displayunits) Result,
concat(spl.operator1, spl.value1, ' ', spl.operator2, spl.value2) spec_limit,
slt.limittypeid,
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

 
where s_sampleid ='S-240320-00005'

'S-240320-00004'







select s.s_sampleid,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
concat(sdi.displayvalue, ' ', sdi.displayunits) Result,
concat(spl.operator1, spl.value1, ' ', spl.operator2, spl.value2) spec_limit,
slt.limittypeid,
sdp.condition
 
from s_sample s
 
inner join sdidata sd
on sd.sdcid='Sample'
and sd.keyid1=s.s_sampleid
 

inner join sdiworkitem sdw
on sdw.sdcid=sd.sdcid
and sdw.keyid1 = sd.keyid1
and sdw.keyid2 = sd.keyid2
and sdw.keyid3 = sd.keyid3
and sdw.workitemid = sd.sourceworkitemid
and sdw.workiteminstance = sd.sourceworkiteminstance
inner join sdidataitem sdi
on sdw.sdcid= sdi.sdcid
and sdw.keyid1 = sdi.keyid1
and sdw.keyid2 = sdi.keyid2
and sdw.keyid3 = sdi.keyid3
and sd.paramlistid = sdi.paramlistid
and sd.paramlistversionid = sdi.paramlistversionid
and sd.variantid = sdi.variantid
and sd.dataset = sdi.dataset

 
left join sdispec si
on si.sdcid=sdi.sdcid
and si.keyid1=sdi.keyid1
and si.keyid2=sdi.keyid2
and si.keyid3=sdi.keyid3
 
left join sdidataitemspec sdp
on sdp.sdcid=sdi.sdcid
and sdp.keyid1=sdi.keyid1
and sdp.keyid2=sdi.keyid2
and sdp.keyid3 = sdi.keyid3
and sdp.paramlistid=sdi.paramlistid
and sdp.paramlistversionid=sdi.paramlistversionid
and sdp.variantid=sdi.variantid
and sdp.dataset=sdi.dataset
and sdp.paramid=sdi.paramid
and sdp.paramtype= sdi.paramtype
and sdp.replicateid= sdi.replicateid
and sdp.specid=si.specid
and sdp.specversionid=si.specversionid
 
inner join specparamlimits spl 
on spl.specid=sdp.specid
and spl.specversionid=sdp.specversionid
and spl.paramlistid=sdp.paramlistid 
and spl.paramlistversionid=sdp.paramlistversionid 
and spl.variantid=sdp.variantid
and spl.paramid=sdp.paramid
and spl.paramtype= sdp.paramtype
 
inner join speclimittype slt
on slt.specid=spl.specid
and slt.specversionid=spl.specversionid
and slt.limittypesequence=spl.limittypesequence



 
where s_sampleid='S-240329-00001'
