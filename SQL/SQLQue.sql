/*
select p1.u_patient2id from u_patient2 as p1 join u_patientrequests3 as p ON p.patient=p1.u_patient2id ;

select count(u_patientrequests3id) from u_patientrequests3 as p group by p.patient;

select p1.patient from u_patient2 as p join u_patientrequests3 as p1 on p.u_patient2id=p1.patient group by p1.patient;
*/

select u_patientrequests3id, status, createdt, completeddate, totalcost from u_patientrequests3;