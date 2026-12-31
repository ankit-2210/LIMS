
select s_productid, productmodeflag, s_productversionid, versionstatus, embeddedspecid, embeddedspecversionid, embeddedsamplingplanid, embeddedsamplingplanversionid 

from s_product where s_productid = 'Gellatin'
 
 
delete from s_product where s_productid = 'Gellatin'

delete from spec where specid = 'Product_Gellatin_1'

delete from s_samplingplan where s_samplingplanid = 'Product_Gellatin_1'
 
select specid, specdesc, specversionid, versionstatus, embeddedflag from spec where specid = 'Product_Gellatin_1'
 
select s_samplingplanid, s_samplingplanversionid, samplingplandesc, versionstatus, 
embeddedflag from s_samplingplan where s_samplingplanid = 'Product_Gellatin_1'
 
select * from specparamitems 
select * from specparamlimits
select * from speclimittype
delete from specrule where specid = 'Product_Gellatin_1'

select * from 

select * from specrule;

select * from sdiworkitem
delete from specrule where keyid1 = 'Gellatin'

