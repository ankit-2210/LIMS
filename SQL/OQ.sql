

select s_productid, productmodeflag, s_productversionid, versionstatus, embeddedspecid, embeddedspecversionid, embeddedsamplingplanid, embeddedsamplingplanversionid 
select * from s_product where s_productid = 'Gellatin'

select * from spec where specid = 'Gellatin'
select * from s_samplingplan

delete  from speclimittype where specid = 'Product_Gellatin_1'


select * from workitem
select * from workitemitem

select * from paramlist
select * from paramlistitem

select * from paramlimits

select * from param

select * from specrule
delete  from specrule where specid = 'Product_Gellatin_2'

select * from specparamitems
select * from specparamlimits
select * from speclimittype
delete from speclimittype where specid = 'Product_Gellatin_1'

delete from s_product where s_productid = 'Gellatin'
delete from spec where specid = 'Product_Gellatin_1'
delete from s_samplingplan where s_samplingplanid = 'Product_Gellatin_1'

select specid, specdesc, specversionid, versionstatus, embeddedflag from spec where specid = 'Product_Gellatin_1'

select s_samplingplanid, s_samplingplanversionid, samplingplandesc, versionstatus, 
embeddedflag from s_samplingplan where s_samplingplanid = 'Product_Gellatin_1'


select * from sdiworkitem where keyid1='Gellatin'


