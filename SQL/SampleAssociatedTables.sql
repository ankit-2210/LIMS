

select * from s_sample where s_sampleid='S-240415-00002';

select * from workitem where workitemid='sample_test';   /* Test Method */
select * from workitemitem where workitemid='sample_test';  /* details of test method */ 

select * from paramlist where paramlistid='sample_param';  /* Paramterlist */
select * from paramlistitem where paramlistid='sample_param'; /* details of paramterlist */ 
select * from param; /* Paramter */

select * from spec where specid='sample_spec';  /* Specification */


select * from s_sample; /* Sample */
select * from sdiworkitem where sdcid='Sample' and keyid1='S-240415-00001';   /* Test Method associated with that particular sample */
select * from sdidata where sdcid='Sample' and keyid1='S-240415-00001';  /* Paramter list associated with that particular sample */
select * from sdidataitem where sdcid='Sample' and keyid1='S-240415-00001';  /* Paramters associated with that particular sample */
 
select * from sdispec where sdcid='Sample' and keyid1='S-240415-00001';  /* Specification associated with that particular sample */
select * from sdidataitemspec where sdcid='Sample' and keyid1='S-240415-00001'; /* Combination of Paramter Limits of Specification and Sample after data entry(condition) */


select * from specparamitems where specid='sample_spec';   /* details of specification (limitlabel)  */
select * from specparamlimits where specid='sample_spec';  /* total data of limittypes entered in paramter limits on specification */
select * from speclimittype where specid='sample_spec';  /* limit types of specification */





