

SELECT s_batch.s_batchid, U_ERPCODE.u_erpcodeid,U_ERPCODE.u_erpnumber,
u_erpcode.u_keyid1, s_batch.U_SUPPLIERSITEID ,
s_batch.securitydepartment, u_erpcode.u_departmentid,
u_erpcode.u_status,  U_ERPCODE.u_sdcid
FROM U_ERPCODE,s_product,s_batch
WHERE s_batch.productid = s_product.s_productid
 AND s_batch.securitydepartment = u_erpcode.u_departmentid
AND u_erpcode.u_keyid1 = s_batch.U_SUPPLIERSITEID 
 AND u_erpcode.u_status = 'Active' 
AND U_ERPCODE.u_sdcid='SupplierSite' 
AND s_batch.s_batchid in ('B-240604-000001')


SELECT s_batch.s_batchid, s_batch.u_cvsfilegenerated, s_batch.outputinterface,
s_batch.batchstatus, s_batch.securitydepartment, s_samplepoint.s_samplepointid, s_samplepoint.U_ERP_CODE  
FROM S_SAMPLEPOINT,s_batch
WHERE s_samplepoint.s_samplepointid = s_batch.U_PRODUCTION_LINE 
AND s_batch.s_batchid in ('B-240604-000001')


SELECT d.departmentid, d.departmentdesc, d.u_sendnoudtosap, u.flow, u.outputinterface
FROM department d, u_intout u WHERE d.departmentid = u.departmentid and d.departmentid IN ('B-FR-STEE-3002')


SELECT value AS directoryid 
FROM u_variables
WHERE u_variablesid = 'SAPInterfaceOut'

select u_erpcode.u_keyid1 from u_erpcode, u_suppliersite where u_erpcode.u_keyid1=u_suppliersiteid


select * from u_erpcode where u_erpcode.u_keyid1='000000040004'


select * from u_erpcode where 
select * from u_suppliersite 


select * from u_erpcode where u_erpcode.u_keyid1='R000082' and u_departmentid='B-FR-STEE-3002';

select s_batch.productid from s_batch where s_batch.s_batchid in ('B-240604-000001')

update s_batch set s_batch.U_SUPPLIERSITEID=NULL  where s_batch.s_batchid in ('B-240604-000001')


select top 10 * from  s_batch order by moddt desc

update s_batch set s_batch.batchstatus='AD'  where s_batch.s_batchid in ('B-240604-000001')

update s_batch set s_batch.batchstatus='AD'  where s_batch.s_batchid in ('B-240820-000003')


select * from s_product where s_productid='00193655'

select * from s_product p where p.producttype='Finished'











