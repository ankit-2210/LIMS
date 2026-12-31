
SELECT s_batch.s_batchid,
 u_erpcode.u_keyid1 , 
  s_product.s_productid, 
 u_erpcode.erpcodedesc,
 s_batch.securitydepartment, u_erpcode.u_departmentid ,
U_ERPCODE.u_erpcodeid, U_ERPCODE.u_erpnumber,
u_erpcode.is_guardian_managed
					FROM U_ERPCODE, s_product, s_batch 
					WHERE s_batch.productid = s_product.s_productid 
					AND s_batch.securitydepartment = u_erpcode.u_departmentid 
					AND s_product.s_productid  = u_erpcode.u_keyid1
					AND u_erpcode.u_status = 'Active' 
					AND U_ERPCODE.u_sdcid = 'Product' 
					AND s_batch.s_batchid in ('B-240820-000003')


--B-240604-000001
--00193655
--R000082
 select u_bbd_ubd,  s_batchid from s_batch where u_bbd_ubd != ''
 
 --B-240912-000002
 s_batchid='';
  select * from s_batch where s_batchid='B-240916-000003';

SELECT S_PRODUCTID, S_PRODUCTVERSIONID, U_SHELF_LIFE, U_SHELF_LIFE_UNITS, U_ADJUSTMENT_SHELF_LIFE FROM S_PRODUCT WHERE S_PRODUCTID IN ('R000082') AND S_PRODUCTVERSIONID = '1'

select * from s_product where s_productid='R000082'


update s_product set u_shelf_life_units='Days' where s_productid='R000082'




select u_keyid1, * from u_erpcode;

select u_erpcode from u_erpcode where u_departmentid='B-FR-STEE-3002' and u_keyid1='R000082';
update u_erpcode set is_guardian_managed='N' where u_departmentid='B-FR-STEE-3002' and u_erpcodeid='200901000006';

select u_erpcode.u_keyid1 from u_erpcode


select u_erpcode from s_product where s_productid='R000082'

select * from u_erpcode where u_erpcode.u_keyid1='R000082' and u_departmentid='B-FR-STEE-3002';
update u_erpcode set u_departmentid='B-FR-STEE-3002' where u_erpcode.u_keyid1='R000082';

select u_keyid1, * from  u_erpcode 


SELECT u_erp_code, s_batch.s_batchid, s_batch.securitydepartment,s_batch.batchstatus, s_batch.productid, s_product.u_producttype,
 s_product.productstage, s_batch.U_PURCHASE_ORDER, s_batch.U_SUPPLIERCOANUMBER, s_batch.U_WORKORDERID, s_batch.u_cvsfilegenerated 
 , u_origin_info

 FROM s_batch,s_product
 WHERE s_batch.productid=s_product.s_productid 
 AND s_batchid in ('B-240820-000003')
 AND u_erp_code is not null 
 AND (u_origin_info is null or u_origin_info !='EXCEL') 



 SELECT value AS directoryid 
 FROM u_variables 
 WHERE u_variablesid = 'SAPInterfaceOut'


 SELECT U_ERPCODE.u_erpcodeid ,U_ERPCODE.u_erpnumber, u_erpcode.u_keyid1,u_intout.departmentid, 
 u_intout.flow, u_intout.outputinterface,s_batch.u_product_id,
 s_batch.U_PURCHASE_ORDER, s_batch.U_SUPPLIERCOANUMBER, s_batch.batchstatus,
s_batch.U_CONFORMRK, s_batch.U_STATUSRK, s_batch.U_COARK, s_batch.U_WORKORDERID, s_batch.U_SUPPLIERLOTNUMBER,
s_batch.U_MARKET_NUMBER, s_batch.U_QUANTITY,
s_batch.U_QUANTITY_UNITS,s_batch.U_ORIGIN_INFO
,s_batch.u_erp_code , department.u_timezone, s_batch.createdt as datecreate, s_batch.u_bbd_ubd as date_bbd_ubd ,
s_batch.s_batchid , s_batch.u_vendor_batch, s_batch.u_erp_class, s_batch.u_decisionremarks, s_batch.u_gradingid,
s_batch.u_reasoncode , s_batch.U_MILKTRACEABILITYTYPE, s_batch.U_SUPPLYMODE 
FROM s_batch, department,u_intout , U_ERPCODE
WHERE s_batch.securitydepartment = department.departmentid 
AND department.departmentid = u_intout.departmentid
AND s_batch.s_batchid in ('B-240604-000001')

select s_batch.securitydepartment
from s_batch, u_erpcode where
s_batch.securitydepartment = u_erpcode.u_departmentid
and
--u_erpcode.u_keyid1='R000082' and
u_erpcode.u_status = 'Active' 
AND U_ERPCODE.u_sdcid = 'Product' 
and
s_batch.s_batchid in ('B-240604-000001')

--");//19193




select * from sdiworkitem where  sdiworkitemid='Caroline_pH'

select * from spec where specid='EUROFINS SCIENCI0002'
 

select * from specparamitems where paramid='ph01test'
select * from paramlistitem where paramlistid='Caroline_pH'




-- S-240919-000000001
select * from s_sample where s_sampleid='S-240925-000000003'
select * from sdiworkitem where sdcid='Sample' and  keyid1='S-240919-000000001'
select * from sdidataitem where sdcid='Sample' and keyid1='S-240919-000000001'
select * from paramlistitem where paramlistid='Caroline_pH'
select * from sdispec where keyid1='S-240919-000000001'
select * from speclimittype where specid='EUROFINS SCIENCI0002'
/--select * from param where 

select * from workitem where workitemid='Test_375'







-- S-240924-000000001

