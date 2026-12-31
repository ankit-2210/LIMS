

select *
from u_plan
 
select *
from u_piinternal -- SDC - PIInternal Template - Raw Material
where u_keyid1 = 'B-240902-000001'
--where planid = 'TDPlan'
 
 
select u_quantity_units , u_quantity , s_batchid
from s_batch
where s_batchid = 'B-240902-000001'
 
select top 10 u_palletorder,batchid, *
from u_pallet
where batchid = 'B-150729-000002'


SELECT u_palletid, CAST(u_palletorder AS NVARCHAR) palletorder 
FROM u_pallet WHERE batchid ='B-240902-000001' ORDER BY u_palletorder



SELECT b.s_batchid AS batchid,  b.productid AS productid, b.u_samplepointid AS samplepointid, b.u_production_line AS productionlineid, b.u_workorderid AS workorderid, b.securitydepartment AS plantid, b.u_productionstage AS productionstage, b.u_quantity AS batchquantity, b.u_supplierid AS supplierid, b.u_suppliersiteid AS suppliersiteid, b.u_destination AS destinationid, b.u_quantity_units AS units, b.u_erp_code AS erpcode, p.u_family1 AS pfamily1id, p.u_family2 AS pfamily2id, p.u_family3 AS pfamily3id, p.u_family4 AS pfamily4id, p.u_family5 AS pfamily5id, p.u_family6 AS pfamily6id, p.u_family7 AS pfamily7id, p.u_family8 AS pfamily8id, p.u_brand1 AS brand1, p.u_brand2 AS brand2, p.u_producttype AS producttype, p.productstage AS productstatus, d.u_parent_department AS cbuid FROM s_batch b, s_product p, department d WHERE b.s_batchid = 'B-240902-000001' AND b.productid = p.s_productid AND b.batchstatus NOT IN ('P','A','R','AWC','AWD') AND b.securitydepartment = d.departmentid
SELECT max(u_erpcode.u_erpnumber) erpnumber FROM u_erpcode JOIN s_product ON u_erpcode.u_keyid1 = s_product.s_productid WHERE u_erpcode.u_sdcid = 'Product' AND u_erpcode.u_status = 'Active' AND s_product.s_productid = 'R000119' AND u_erpcode.u_departmentid = 'B-IR-WEXF-3500'
SELECT u_claimid AS claimid FROM s_productu_claim WHERE s_productid = 'R000119'
SELECT u_ingredientid AS ingredientid FROM s_productu_ingredient WHERE s_productid = 'R000119'

SELECT u_planid as planid FROM u_plan WHERE ( productid IS NULL OR productid = 'R000119' ) AND ( producttype IS NULL OR producttype = 'Raw Material' ) AND ( planstatus = 'Approved' ) AND ( prod_family1 IS NULL ) AND ( prod_family2 IS NULL ) AND ( prod_family3 IS NULL ) AND ( prod_family4 IS NULL ) AND ( prod_family5 IS NULL ) AND ( prod_family6 IS NULL ) AND ( prod_family7 IS NULL ) AND ( prod_family8 IS NULL ) AND ( brand1 IS NULL ) AND ( brand2 IS NULL ) AND ( organization IS NULL OR organization = 'B-IR-WEXF-3500' OR organization = 'B-IR-3500' ) AND ( supplierid IS NULL ) AND ( suppliersiteid IS NULL ) AND ( productionstage IS NULL ) AND ( destinationid IS NULL ) AND ( samplepointid IS NULL AND point_group IS NULL ) AND ( productstatus IS NULL OR productstatus = 'Active' ) AND ( claimid IS NULL OR claimid IN ('') ) AND ( ingredientid IS NULL OR ingredientid IN ('') )

-- getPlanAnalysis 
SELECT Pi.U_Planitemid As Planitemid, Pi.Paramlistid As Paramlistid, Pi.Variantid As Variantid, Maxprl.Paramlistversionid AS paramlistversionid, Pi.Planid As Planid, Pi.Many_Samples_Flag As Manysamples, f.frequencytype as frequencytype, f.numberfrequency as numberoffrequency, f.numberexecution as numberofanalysis, Pi.Batch_Cmpt As Batchcounter, Pi.Last_Execution As Lastexecutiondt, Pi.Laboratoryid As Laboratoryid, Pi.Relevant As Relevant, Pi.Relevant_Conformity As Relevant_Conformity, Pi.u_qcshipmentflag As u_qcshipmentflag, Pln.Process_Phase As process_phase, Pln.sampling_location As sampling_location, Prl.u_category AS category, Pi.usersequence AS usersequence, pi.internalfrequency, pi.frequenceid, department.u_preprequiredflag AS preprequiredflag FROM U_Plan Pln JOIN U_Planitem Pi ON pln.U_Planid = Pi.Planid JOIN U_Frequency F On Pi.Frequenceid = F.U_Frequencyid JOIN (Select pl.Paramlistid As Paramlistid, pl.Variantid As Variantid, CAST(Max(Paramlistversionid) AS NVARCHAR) As Paramlistversionid, securitydepartment From Paramlist Pl Where Versionstatus = 'A' Group By Pl.Paramlistid, Pl.Variantid, securitydepartment ) Maxprl ON Maxprl.Paramlistid = Pi.Paramlistid And Maxprl.Variantid = Pi.Variantid And Maxprl.Securitydepartment = Pi.Organization Join Paramlist Prl On Prl.Paramlistid = Maxprl.Paramlistid And Prl.Variantid = Maxprl.Variantid And Prl.Paramlistversionid = Maxprl.Paramlistversionid JOIN department ON Pi.Laboratoryid = department.departmentid Where Pln.U_Planid IN ('TDPlan','TestEagle4','Testing sourav', 'TestEagle_ankit')


--Paramlist, U_Planitem
select  internalfrequency, Batch_Cmpt from U_Planitem where u_planitemid='PI-150810-00003'
update U_Planitem set Batch_Cmpt=0 where u_planitemid='PI-150810-00004'
select * from U_Planitem 

update U_Planitem set Batch_Cmpt=NULL where u_planitemid='tathagatad24082800002'


SELECT sdis.keyid1 AS productid, s.specid AS specid, s.specversionid, s.securitydepartment AS securitydepartment FROM sdispec sdis, spec s WHERE sdis.sdcid = 'Product' AND sdis.keyid1 = 'R000119' AND s.specid = sdis.specid AND s.specversionid =( SELECT MAX(s2.specversionid) FROM spec s2 WHERE s2.specid = s.specid AND s2.securitydepartment = s.securitydepartment AND s2.versionstatus = 'A' ) AND s.securitydepartment = 'B-IR-WEXF-3500'


select u_keyid1, copies, * from u_piinternal where u_keyid1='B-240902-000001'	


update s_batch set batchstatus='P' where  s_batchid IN ('B-240902-000001')

select * from u_pallet   where u_palletid in ('P-170331-00004', 'P-170410-00060');
SELECT u_palletid, CAST(u_palletorder AS NVARCHAR) palletorder FROM u_pallet WHERE batchid = 'B-240902-000001' ORDER BY u_palletorder
update u_pallet set u_palletorder='5' WHERE u_palletid = 'P-170410-00060'

select * from u_pallet   where u_palletid in ('tathagatad24082800002')

--P-170331-00004

SELECT * FROM s_batch
WHERE s_batchid IN ('B-240902-000001')
AND batchstatus <> 'P' 


--R000119

SELECT u_claimid AS claimid FROM s_productu_claim WHERE s_productid='R000119'

SELECT u_ingredientid AS ingredientid FROM s_productu_ingredient  WHERE s_productid='R000119'

select producttype FROM s_product WHERE s_productid='R000119'


select u_planversionid from u_plan





