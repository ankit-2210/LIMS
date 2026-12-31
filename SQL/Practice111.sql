
select * from study where studyid='STY-00022'

select s_startdt, completeddt from study where studyid='STY-00020'


select s_startdt, completeddt, schedulerule, timepoint_usersequence from v_stabilitystudy where studyid='STY-00022'
select *  from v_stabilitystudy where studyid='STY-00022'



select s.s_sampleid, 
st.s_startdt, 
substring(s.schedulerulelabel, 1, CHARINDEX(' ', s.schedulerulelabel)) as firstvalue, 
substring(s.schedulerulelabel, CHARINDEX(' ', s.schedulerulelabel)+1, CHARINDEX(' ', s.schedulerulelabel + ' ',
CHARINDEX(' ', s.schedulerulelabel)+1)- CHARINDEX(' ', s.schedulerulelabel)-1) as secondvalue,
st.completeddt,
s.schedulerulelabel,
w.workorderid, 
w.workorderlabel, 
w.workorderstatus, 
CONVERT(VARCHAR(10),w.duedt, 103 ) as pulldate,
w.completedt, 
w.messagetext
from study st inner join s_sample s 
on st.studyid=s.studyid
inner join workorder w 
on w.workorderid=s.workorderid 
where s.studyid='STY-00022'








with cte (studyid, s_startdt, firstvalue, secondvalue, completedt) as(

 select st.studyid, 
CONVERT(Varchar(10), st.s_startdt, 111) s_startdt,

substring(s.schedulerulelabel, 1, CHARINDEX(' ', s.schedulerulelabel)) as firstvalue, 
substring(s.schedulerulelabel, CHARINDEX(' ', s.schedulerulelabel)+1, CHARINDEX(' ', s.schedulerulelabel + ' ',
CHARINDEX(' ', s.schedulerulelabel)+1)- CHARINDEX(' ', s.schedulerulelabel)-1) as secondvalue,
st.completeddt
from study st inner join s_sample s 
on st.studyid=s.studyid
inner join workorder w 
on w.workorderid=s.workorderid 
where s.studyid='STY-00020')

select max(c.comt) from study s1 join 
(
select cte.studyid, cte.s_startdt, 
cte.firstvalue, cte.secondvalue, 
CONVERT(Varchar(10),
	case
		when cte.completedt is NULL then
			case
				when cte.secondvalue='Week' or cte.secondvalue='Weeks' then dateadd(week, CAST(cte.firstvalue as INT), cte.s_startdt)
				when cte.secondvalue='Months' then dateadd(month, CAST(cte.firstvalue as INT), cte.s_startdt)
				else
					cte.s_startdt
			end
		else
			cte.completedt
	end				
, 111) as comt,
cte.completedt
from cte ) as c on c.studyid=s1.studyid
where s1.studyid='STY-00020' 










with cte (studyid, s_startdt, firstvalue, secondvalue, completedt) as(
	select st.studyid, 
		CONVERT(Varchar(10), st.s_startdt, 111) s_startdt,
		substring(s.schedulerulelabel, 1, CHARINDEX(' ', s.schedulerulelabel)) as firstvalue, 
		substring(s.schedulerulelabel, CHARINDEX(' ', s.schedulerulelabel)+1, CHARINDEX(' ', s.schedulerulelabel + ' ',
		CHARINDEX(' ', s.schedulerulelabel)+1)- CHARINDEX(' ', s.schedulerulelabel)-1) as secondvalue,
		st.completeddt
	from study st inner join s_sample s on st.studyid=s.studyid
	inner join workorder w on w.workorderid=s.workorderid 
	where s.studyid='STY-00022'
)

select s.studyid, 
c1.mxcomptd as completedt,
DATEDIFF(day, CONVERT(Varchar(10), s.s_startdt, 111), c1.mxcomptd) as duration,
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
from study s inner join study_scheduleplan ssp 
on ssp.studyid=s.studyid 
inner join scheduleplan sp 
on ssp.scheduleplanid=sp.scheduleplanid
inner join schedulecondition sc  
on sp.scheduleplanid = sc.scheduleplanid
inner join(
	select max(c.comtp) as mxcomptd, 
	s1.studyid 
	from study s1 join (
		select cte.studyid, 
		cte.s_startdt, 
		cte.firstvalue, 
		cte.secondvalue, 
		CONVERT(Varchar(10),
		case
			when cte.completedt is NULL then
				case
					when cte.secondvalue='Week' or cte.secondvalue='Weeks' then dateadd(week, CAST(cte.firstvalue as INT), cte.s_startdt)
					when cte.secondvalue='Months' then dateadd(month, CAST(cte.firstvalue as INT), cte.s_startdt)
					else
						cte.s_startdt
				end
			else
				cte.completedt
		end, 111) as comtp,
	cte.completedt
	from cte ) as c 
	on c.studyid=s1.studyid
	where s1.studyid='STY-00022' 
	group by s1.studyid) as c1
	on c1.studyid=s.studyid;

