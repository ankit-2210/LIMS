


select r.reagentlotid, reagentlotdesc, t.trackitemid, s_sampleid, 
s.samplestatus, r.amountinitial, r.amountinitialunits, t.containertypeid
from reagentlot r  join s_sample s on r.reagentlotid=s.reagentlotid  join trackitem t on 
t.linkkeyid1=r.reagentlotid where s.reagentlotid='RL-0000012'

select * from reagentlot where reagentlotid='RL-0000012'

select * from trackitem where linkkeyid1='RL-0000012'


select * from s_sample where reagentlotid='RL-0000012'





