

select s.studyid, 
case
	when s.studystatus='C' then 'Completed'
	when s.studystatus='A' then 'Active'
	when s.studystatus='N' then 'Not Started'
	when s.studystatus='P' then 'Pending Approval'
	else s.studystatus
end as sstatus,
s.studysuiteid,
s.ownersysuserid,
s.s_batchid, 
s.s_productid, 
s.containertypeid, 
s.s_manufacturedt, 
s.s_manufacturelocation, 
s.studydesc, 
s.s_purpose, 
s.notes, 
CONVERT(VARCHAR(10), s.s_startdt, 103 ) s_startdt,
s.completeddt,
s.s_batchid,
s.protocolid,
sc.conditionlabel, 
sc.orientation,
sc.storageenvid,
CONVERT(VARCHAR(10), sc.startdt, 103 ) startdt,
case
	when sc.conditionstatus='C' then 'Completed'
	when sc.conditionstatus='R' then 'Running'
	when sc.conditionstatus='N' then 'Not Running'
	when sc.conditionstatus='P' then 'Pending Approval'
	else sc.conditionstatus
end as conditionstatus,
sc.qtypull,
sc.qtypulltype,
sc.qtyreserve,
sc.qtypullunits,
sc.qtyreserveunits,
sc.scheduleplanid,
sc.scheduleconditionid
from study s inner join study_scheduleplan ssp on ssp.studyid=s.studyid 
inner join scheduleplan sp on ssp.scheduleplanid=sp.scheduleplanid
inner join schedulecondition sc  on sp.scheduleplanid = sc.scheduleplanid

where s.studyid in ('STY-00022')

select * from schedulecondition


select * from s_sample;

select * from study where studyid='STY-00022'
select * from s_batch where s_batchid='B-29092023-00009'


select * from study_scheduleplan where studyid='STY-00022'
select * from scheduleplan where scheduleplanid='Y_21'
select * from schedulecondition where scheduleplanid='Y_21'

select * from scheduleconditionrefitem;



select * from study s 
inner join v_stabilitystudy ss on 
s.studyid=ss.studyid
where s.studyid='STY-00022' 


select * from v_stabilitystudy where studyid='STY-00022'
select eventplan, eventplanitem from s_sample where studyid='STY-00022'; 


select * from trackitem;

select * from schedulecondition_trackitem where scheduleplanid='Y_21'


select su.labelpath, t.qtycurrenttype, t.qtycurrent, t.qtyunits
 from trackitem t inner join schedulecondition_trackitem st 
on st.trackitemid=t.trackitemid 
left join storageunit su on su.storageunitid=t.currentstorageunitid
where st.scheduleplanid='Y_21' and st.scheduleconditionid='0'


select * from schedulecondition_trackitem
select labelpath from storageunit

select ss.planitemstatus, ss.eventstatus from study s 
inner join v_stabilitystudy ss on 
s.studyid=ss.studyid
left join workorder w on w.scheduleplanid=ss.scheduleplanid
and w.scheduleplanitemid=ss.scheduleplanid
where s.studyid='STY-00022' 


select * from workorder w where w.studyid='STY-00022' 

select s.s_sampleid, s.schedulerulelabel, w.workorderid, w.workorderlabel, w.workorderstatus, 
CONVERT(VARCHAR(10), w.duedt, 103 ) as date1, w.completedt, w.messagetext
 from s_sample s inner join workorder w on w.workorderid=s.workorderid 
 where s.studyid='STY-00022'  

 select * from s_sample s where s.sstudyid='STY-00022' group by s.schedulerulelabel

workorderid, workorderlabel, workorderstatus, duedt, completedt, messagetext,

select * from scheduleconditionrefitem 




select s.s_sampleid, 
s.schedulerulelabel, 
w.workorderid, 
w.workorderlabel, 
w.workorderstatus, 
CONVERT(VARCHAR(10),w.duedt, 103 ) as pulldate,
 w.completedt, 
 w.messagetext
 from s_sample s 
 inner join workorder w 
 on w.workorderid=s.workorderid 
 where s.studyid='STY-00022'


 select  
w.workorderid,
w.workorderstatus,
 w.messagetext,
 s.schedulerulelabel
 from s_sample s 
 inner join workorder w 
 on w.workorderid=s.workorderid 
 where s.studyid='STY-00022' group by w.workorderid,
 w.workorderstatus,w.messagetext,
 s.schedulerulelabel







 select s.studyid, 
case
	when s.studystatus='C' then 'Completed'
	when s.studystatus='A' then 'Active'
	when s.studystatus='N' then 'Not Started'
	when s.studystatus='P' then 'Pending Approval'
	else s.studystatus
end as sstatus,
s.studysuiteid,
s.ownersysuserid,
s.s_batchid, 
s.s_productid, 
s.containertypeid, 
s.s_manufacturedt, 
s.s_manufacturelocation, 
s.studydesc, 
s.s_purpose, 
s.notes, 
CONVERT(VARCHAR(10), s.s_startdt, 103 ) s_startdt,
s.completeddt,
s.s_batchid,
s.protocolid,
sc.conditionlabel, 
sc.orientation,
sc.storageenvid,
CONVERT(VARCHAR(10), sc.startdt, 103 ) startdt,
case
	when sc.conditionstatus='C' then 'Completed'
	when sc.conditionstatus='R' then 'Running'
	when sc.conditionstatus='N' then 'Not Running'
	when sc.conditionstatus='P' then 'Pending Approval'
	else sc.conditionstatus
end as conditionstatus,
sc.qtypull,
sc.qtypulltype,
sc.qtyreserve,
sc.qtypullunits,
sc.qtyreserveunits,
sc.scheduleplanid,
sc.scheduleconditionid
from study s inner join study_scheduleplan ssp on ssp.studyid=s.studyid 
inner join scheduleplan sp on ssp.scheduleplanid=sp.scheduleplanid
inner join schedulecondition sc  on sp.scheduleplanid = sc.scheduleplanid

where s.studyid in ($P!{SAPPHIRE_KEYID1List})




