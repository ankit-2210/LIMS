

select * from units where unitsid='gram';


select * from a_paramlistitem order by createdt desc
select * from a_paramlimits order by createdt desc
select * from a_specparamitems order by createdt desc
select * from a_specparamlimits order by createdt desc
select * from a_unitconversion
select * from a_units



Insert into units 
Values (newunitsid, unitsdesc);


select unitsid, unitsdesc, * from units where unitsid='mg/ml'
select * from unitconversion where unitsid='mg/ml' or tounits='gram'




select * from units

-- paramlimits, paramlistitem, specparamitems, specparamlimits

update paramlistitem
set displayunits ='gram'
where paramlistid = 'ankit_pl'

update paramlimits
set unitsid ='gram'
where paramlistid = 'ankit_pl'

update specparamitems
set unitsid ='gram'
where paramlistid = 'ankit_pl'

update specparamlimits
set unitsid ='gram'
where paramlistid = 'ankit_pl'

select * from param


select displayunits, * from paramlistitem where displayunits ='gram'
select unitsid, * from paramlimits where unitsid ='gram'
select unitsid, * from specparamitems where unitsid ='gram'
select unitsid, * from specparamlimits  where unitsid ='gram'
select * from unitconversion where unitsid='gram'
select * from unitconversion where tounits='gram' 

select * from a_units



select pli.paramlistid, pli.paramlistversionid, 
pli.variantid, pli.paramid,
pli. paramtype, pli.displayunits
from paramlistitem pli 
where pli.displayunits = 'Unit1'

select plm.paramlistid, plm.paramlistversionid, 
plm.variantid, plm.paramid,
plm. paramtype, plm.unitsid, plm.limittypeid
from paramlimits plm
where plm.unitsid = 'Unit1'

select spi.specid, spi.specversionid,  
spi.paramlistid, spi.paramlistversionid, 
spi.variantid, spi.paramid,
spi. paramtype, spi.unitsid
from specparamitems spi 
where spi.unitsid = 'mg/ml';

select spl.specid, spl.specversionid,
spl.limittypesequence,
spl.paramlistid, spl.paramlistversionid, 
spl.variantid, spl.paramid,
spl. paramtype, spl.unitsid
from specparamlimits spl 
where spl.unitsid = 'Unit1'

select * from unitconversion where unitsid='gram' or tounits='gram'

select * from specparamlimits

select * from un

update unitconversion
set tounits ='kg'
 where unitsid = 'gram'
 
select * from unitconversion uc where uc.unitsid = 'gram'
select unitsid, tounits, 
expression from unitconversion 
where unitsid = 'gram' 
or tounits='gram'


update unitconversion 
set tounits=@newParamid 
where unitsid = 'µg/100ml'

update units 
set unitsdesc=@newParamid 
where unitsid = 'µg/100ml'

update specparamlimits
set unitsid='gram'
where paramlistid = 'ankit_pl'

