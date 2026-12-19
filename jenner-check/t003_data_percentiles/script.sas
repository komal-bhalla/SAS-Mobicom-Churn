ods select quantiles;
proc univariate data = finaltel1;
var opk_dat_mean blck_dat_MEAN datovr_mean datovr_Range drop_dat_mean;
run;
proc univariate data=finaltel1 noprint;
 var opk_dat_mean blck_dat_MEAN datovr_mean datovr_Range drop_dat_mean;
 output out=pctl pctlpts=20 50 90 pctlpre=p;
run;
