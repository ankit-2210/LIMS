
select * from u_requesttest

select 
up.u_personrequestid, up.completeddt, up.totalcost, up.status,
up.patientid, concat(up.firstname, ' ', up.lastname) as name, up.emailid,
up.country, up.state, up.city,
ur.workitemid, ur.workitemversionid, ur.costoftest,
ur.collectedsampleid, ur.sampletypeid, ur.samplestatus 
from u_personrequest up left join u_requesttest ur 
on up.u_personrequestid=ur.u_personrequestid where 
up.u_personrequestid='R--00015' ;

select * from u_personrequest;


select s.samplestatus as status, s.sampletypeid as sampletype, 
ur.u_personrequestid as requestid, s.moddt as modifyDate from s_sample s
join u_requesttest ur on s.s_sampleid = ur.collectedsampleid
where ur.collectedsampleid in ('S-260703-00010', 'S-260703-00009')


select samplestatus as status from s_sample where s_sampleid in ('S-260704-00001');


select * from sdiapproval where sdcid='PersonRequest' and keyid1='R--00019'
update sdiapproval set approvalflag='U' where sdcid='PersonRequest' and keyid1='R--00009'


select sdcid, keyid1, approvaltypeid from sdiapproval where sdcid='PersonRequest' and keyid1='R--00011'


select * from sdiapproval where keyid1='U-08-26-00004';


select status from u_personrequest where u_personrequestid='R--00011'

SELECT COALESCE(SUM(costoftest),0) AS totalcost FROM u_requesttest WHERE u_personrequestid='R--00011'



select * from s_sample s
join u_requesttest ur on s.s_sampleid = ur.collectedsampleid
where ur.collectedsampleid in ('S-260703-00010', 'S-260703-00009') 
and ur.u_personrequestid='R--00010'




select 
s.s_sampleid, 
s.sampletypeid,
s.samplestatus, 
sw.workitemid, 
sd.paramlistid, 
sd.paramlistversionid, 
sd.variantid, 
sd.paramid, 
sd.paramtype
 from s_sample s join sdiworkitem sw on s.s_sampleid=sw.keyid1 
join sdidataitem sd on sw.keyid1=sd.keyid1
join u_requesttest ur on s.s_sampleid = ur.collectedsampleid
where ur.u_personrequestid='R--00010'




select * from sdiworkitem where sdcid='Sample' and keyid1='S-260703-00010';   
select * from sdidataitem where sdcid='Sample' and keyid1='S-260703-00010';


select s.samplestatus as status, s.sampletypeid as sampletype, 
ur.u_personrequestid as requestid, s.moddt as modifyDate from s_sample s
join u_requestt ur on s.s_sampleid = ur.collectedsampleid
where ur.collectedsampleid in ('S-260703-00010', 'S-260703-00009')




select count(*) as rows from sdiapproval  where sdcid='PersonRequest' and keyid1='R--00007'

select count(*) as countRows from sdiapproval where sdcid='PersonRequest' and keyid1='R--00007'


select 
s.s_sampleid, 
s.sampletypeid,
s.samplestatus, 
sw.workitemid, 
sd.paramlistid, 
sd.paramlistversionid, 
sd.variantid, 
sd.paramid, 
sd.paramtype,
sd.displayvalue
from s_sample s join sdiworkitem sw on s.s_sampleid=sw.keyid1 
join sdidataitem sd on sw.keyid1=sd.keyid1
join u_requesttest ur on s.s_sampleid = ur.collectedsampleid
where s.s_sampleid='S-260704-00001'


select 
ur.workitemid, ur.workitemversionid, ur.costoftest,
ur.collectedsampleid, ur.sampletypeid, ur.samplestatus 
from u_personrequest up left join u_requesttest ur 
on up.u_personrequestid=ur.u_personrequestid where 
up.u_personrequestid ='R--00015';


select 
up.u_personrequestid, up.completeddt, up.totalcost, up.status,
up.patientid, concat(up.firstname, ' ', up.lastname) as name, up.emailid,
up.country, up.state, up.city,
ur.workitemid, ur.workitemversionid, ur.costoftest,
ur.collectedsampleid, ur.sampletypeid, ur.samplestatus 
from u_personrequest up left join u_requesttest ur 
on up.u_personrequestid=ur.u_personrequestid where 
up.u_personrequestid in ('R--00015');
