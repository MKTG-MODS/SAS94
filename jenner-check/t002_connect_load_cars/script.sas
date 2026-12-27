/* From Connect.to.CAS.Viya.from.SAS94.sas: the CAS libref is pointed at a local directory so the steps run on their own */
libname mycas ".";

/* 1. Using the DATA STEP to load CAS */
data mycas.cars;
   set sashelp.cars;
run;

/* Create copy of HEART in SAS 9.4 WORK library */
PROC COPY in=sashelp out=work ;
   SELECT heart ;
run;
