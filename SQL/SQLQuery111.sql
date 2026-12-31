select s.s_sampleid,
sdw.workitemid,
sd.paramlistid,
sdi.paramid,
concat(spl.operator1, spl.value1, ' ', spl.operator2, spl.value2) 
Limit,
concat(sdi.displayvalue, ' ', sdi.displayunits) Result,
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




 



where s_sampleid='S-240329-00001'