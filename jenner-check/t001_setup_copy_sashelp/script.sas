/* From setup.sas: the CAS libref is pointed at a local directory so the step runs on its own */
libname sas7bdat ".";

proc copy in=sashelp out=sas7bdat;
   select baseball cars heart;
run;
