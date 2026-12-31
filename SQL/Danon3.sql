select * from paramlistitem where paramid ='ph01test'  -- 9 PL
select * from  paramlimits where paramid = 'ph01test' ; -- 1 limit
select * from  specparamitems  where paramid ='ph01test' ; -- 5 rows
select * from  specparamlimits   where paramid = 'ph01test'  -- 2 rows
select * from   u_textspec   where paramid = 'ph01test' ; -- 5 rows
select * from   reagenttype  where targetconcentrationparamid = 'ph01test'  -- 0
select * from   spc_ccparamitem   where paramid = 'ph01test' ; --0
select * from  param  where paramid = 'ph01test' ; -- 1 rows


BEGIN TRANSACTION;
 
DECLARE @paramid AS VARCHAR(100) = 'ph01test'
DECLARE @newParamid AS VARCHAR(100) = 'ph01test01'
 
update paramlistitem set paramid = @newParamid where paramid = @paramid; -- 9 PL
update paramlimits set paramid = @newParamid  where paramid = @paramid; -- 1 limit
update specparamitems set paramid = @newParamid  where paramid = @paramid; -- 5 rows
update  specparamlimits set paramid = @newParamid  where paramid = @paramid; -- no rows
update  u_textspec set paramid = @newParamid  where paramid = @paramid; -- 5 rows
update  reagenttype set targetconcentrationparamid = @newParamid  where targetconcentrationparamid = @paramid; -- 0
update  spc_ccparamitem set paramid = @newParamid  where paramid = @paramid; --0
-- update  param set paramid = @newParamid  where paramid = @paramid;
COMMIT;


select securitydepartment, * from department


select securitydepartment, plt.paramid, * from paramlist pl join paramlistitem plt on 
pl.paramlistid=plt.paramlistid and pl.paramlistversionid=plt.paramlistversionid 
and pl.variantid=plt.variantid
where pl.securitydepartment='B-FR-VILL-3001'



select * from param where paramid='dfd_params'


UPDATE paramlistitem
SET paramlistitem.paramid='dfd_param_update37'
FROM paramlistitem
JOIN paramlist ON paramlistitem.paramlistid=paramlist.paramlistid
and paramlistitem.paramlistversionid=paramlist.paramlistversionid
and paramlistitem.variantid=paramlist.variantid 
where paramlistitem.paramid ='dfd_params' and paramlist.securitydepartment='B-FR-VILL-3001'

UPDATE paramlimits
SET paramlimits.paramid='dfd_param_update37'
FROM paramlimits
JOIN paramlist ON paramlimits.paramlistid=paramlist.paramlistid
and paramlimits.paramlistversionid=paramlist.paramlistversionid 
and paramlimits.variantid=paramlist.variantid 
where paramlimits.paramid ='dfd_params' and paramlist.securitydepartment='B-FR-VILL-3001'

UPDATE specparamitems
SET specparamitems.paramid='dfd_param_update37'
FROM specparamitems
JOIN paramlist ON specparamitems.paramlistid=paramlist.paramlistid
and specparamitems.paramlistversionid=paramlist.paramlistversionid 
and specparamitems.variantid=paramlist.variantid 
where specparamitems.paramid ='dfd_params' and paramlist.securitydepartment='B-FR-VILL-3001'

UPDATE specparamlimits
SET specparamlimits.paramid='dfd_param_update37'
FROM specparamlimits
JOIN paramlist ON specparamlimits.paramlistid=paramlist.paramlistid
and specparamlimits.paramlistversionid=paramlist.paramlistversionid 
and specparamlimits.variantid=paramlist.variantid 
where specparamlimits.paramid ='dfd_params' and paramlist.securitydepartment='B-FR-VILL-3001'

UPDATE u_textspec
SET u_textspec.paramid='dfd_param_update37'
FROM u_textspec
JOIN paramlist ON u_textspec.paramlistid=paramlist.paramlistid
and u_textspec.paramlistversionid=paramlist.paramlistversionid 
and u_textspec.variantid=paramlist.variantid 
where u_textspec.paramid ='dfd_params' and paramlist.securitydepartment='B-FR-VILL-3001'

UPDATE reagenttype
SET reagenttype.targetconcentrationparamid='dfd_param_update37'
FROM reagenttype
JOIN paramlist ON reagenttype.paramlistid=paramlist.paramlistid
and reagenttype.paramlistversionid=paramlist.paramlistversionid 
and reagenttype.variantid=paramlist.variantid 
where reagenttype.targetconcentrationparamid ='dfd_params' and paramlist.securitydepartment='B-FR-VILL-3001'


UPDATE spc_ccparamitem
SET spc_ccparamitem.paramid='dfd_param_update37'
FROM spc_ccparamitem
JOIN paramlist ON spc_ccparamitem.paramlistid=paramlist.paramlistid
and spc_ccparamitem.paramlistversionid=paramlist.paramlistversionid 
and spc_ccparamitem.variantid=paramlist.variantid 
where spc_ccparamitem.paramid ='dfd_params' and paramlist.securitydepartment='B-FR-VILL-3001'




select * from specparamitems sp where paramid='dfd_params'

update specparamitems set paramid = @newParamid  where paramid = @paramid; 
specparamlimits

select paramlistid, paramid from paramlistitem where paramid='dfd_params';






 



select pli. paramlistid, pli. paramlistversionid, 
pli.variantid, pli.paramid,
pli. paramtype
from paramlistitem pli 
join paramlist pl 
on pl.paramlistid = pli.paramlistid 
and pl.paramlistversionid = pli.paramlistversionid 
and pl.variantid = pli.variantid 
where  pl.securitydepartment = 'W-FR-EVIA-5000' 
and pli.paramid = 'ra_update375_2_1';
 
select plm. paramlistid, plm. paramlistversionid, 
plm.variantid, plm.paramid,
plm. paramtype,
plm.limittypeid
from paramlimits plm 
join paramlist pl 
on pl.paramlistid = plm.paramlistid 
and pl.paramlistversionid = plm.paramlistversionid 
and pl.variantid = plm.variantid 
where  pl.securitydepartment = 'W-FR-EVIA-5000' 
and plm.paramid = 'ra_update375_2_1';
 
select spi.specid, spi.specversionid, spi.paramlistid, 
spi.paramlistversionid, spi.variantid, spi.paramid, spi.paramtype
from specparamitems spi 
join spec sp 
on sp.specid = spi.specid 
and sp.specversionid = spi.specversionid
where  sp.securitydepartment = 'W-FR-EVIA-5000' 
and spi.paramid = 'ra_update375_2_1';
 
select spl.specid, spl.specversionid, spl.paramlistid, 
spl.paramlistversionid, spl.variantid, spl.paramid, spl.paramtype, 
spl.limittypesequence
from specparamlimits spl 
join spec sp 
on sp.specid = spl.specid 
and sp.specversionid = spl.specversionid
where  sp.securitydepartment = 'W-FR-EVIA-5000' 
and spl.paramid = 'ra_update375_2_1';
 
select u_textspecid
from u_textspec
where paramid = 'ra_update375_2_1' and securitydepartment = 'W-FR-EVIA-5000'
 
select reagenttypeid, reagenttypeversionid
from reagenttype 
where targetconcentrationparamid = 'ra_update375'
 
select spc_ccparamitemid, spc_ccparamitemversionid
from spc_ccparamitem 
where paramid = 'ra_update375'



update pli
set pli.paramid = 'ra_update375_2_1'
from paramlistitem pli 
join paramlist pl 
on pl.paramlistid = pli.paramlistid 
and pl.paramlistversionid = pli.paramlistversionid 
and pl.variantid = pli.variantid 
where  pl.securitydepartment = 'W-FR-EVIA-5000' 
and pli.paramid = 'ra_update375_2';
 
update plm
set plm.paramid = 'ra_update375_2_1'
from paramlimits plm 
join paramlist pl 
on pl.paramlistid = plm.paramlistid 
and pl.paramlistversionid = plm.paramlistversionid 
and pl.variantid = plm.variantid 
where  pl.securitydepartment = 'W-FR-EVIA-5000' 
and plm.paramid = 'ra_update375_2';
 
update spi
set spi.paramid = 'ra_update375_2_1'
from specparamitems spi 
join spec sp 
on sp.specid = spi.specid 
and sp.specversionid = spi.specversionid
where  sp.securitydepartment = 'W-FR-EVIA-5000' 
and spi.paramid = 'ra_update375_2';
 
update spl
set spl.paramid = 'ra_update375_2_1'
from specparamlimits spl 
join spec sp 
on sp.specid = spl.specid 
and sp.specversionid = spl.specversionid
where  sp.securitydepartment = 'W-FR-EVIA-5000' 
and spl.paramid = 'ra_update375_2';
 
update  u_textspec 
set paramid = 'ra_update375_2_1'  
where paramid = 'ra_update375_2' 
and securitydepartment = 'W-FR-EVIA-5000';
 
update  reagenttype 
set targetconcentrationparamid = 'ph01test'  
where targetconcentrationparamid = 'ph01';
update  spc_ccparamitem 
set paramid = 'ph01test'  
where paramid = 'ph01';



select * from u_textspec where 
paramid = 'ra_update375_1_12' 
and securitydepartment = 'B-FR-VILL-3001';
 


select spl.specid, spl.specversionid, spl.paramlistid, 
spl.paramlistversionid, spl.variantid, spl.paramid, spl.paramtype, 
spl.limittypesequence
from specparamlimits spl 
join spec sp 
on sp.specid = spl.specid 
and sp.specversionid = spl.specversionid
where  sp.securitydepartment = 'B-FR-VILL-3001'
and spl.paramid = 'dfd_params';

select u_textspecid
from u_textspec
where paramid = 'dfd_params' and securitydepartment = 'B-FR-VILL-3001'

select * from reagenttype

select rt.reagenttypeid, rt.reagenttypeversionid
from reagenttype rt
join paramlist pl on rt.paramlistid = pl.paramlistid
and rt.paramlistversionid = pl.paramlistversionid 
and rt.variantid = pl.variantid
where rt.targetconcentrationparamid = 'dfd_params'
and pl.securitydepartment = 'B-FR-VILL-3001';

select spc.spc_ccparamitemid, spc.spc_ccparamitemversionid
from spc_ccparamitem spc
join paramlist pl on spc.paramlistid=pl.paramlistid
and spc.paramlistversionid=pl.paramlistversionid 
and spc.variantid=pl.variantid 
where spc.paramid ='dfd_params'
and pl.securitydepartment='B-FR-VILL-3001';


select * from u_textspec where  u_textspecid='tp24012400230'

select * from spc_ccparamitem where paramid='ra_param'


update spc_ccparamitem set paramid='ra_param'
where  spc_ccparamitemid='TEST_support-017'
