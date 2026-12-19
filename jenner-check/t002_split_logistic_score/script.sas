proc surveyselect data = finaltel2
method = srs
out = finalsample1
samprate = 0.5 
outall;
run;
data training validatefinal;
set finalsample1;
if selected = 0 then output training;
else if selected = 1 then output validatefinal;
run;
proc logistic data = training descending;
model churn = AVGMOU AVG3MOU PLCD_VCE_bkt drop_blk_bkt iwylis_vce_mean changmou drop_vce_range drop_vce_mean
areaa_ismount aslflag Mean_totmrc age11 isasian ishisp isafro hndpr Mean_ovrmou Meanroam hnd_new no_child
webcap_ind model actvsubs uniqsubs retcall_ind rship_age eqp_age totcalls_bkt income_bkt callwait_bkt roam_ind
areaa_iscity areaa_isrural mou6avg woman_ind car_new car_reg car_up credclas_a dwell_a one_model ovrevmean / selection = forward ctable lackfit;
run;
proc logistic data = validatefinal descending;
model churn = AVGMOU AVG3MOU plcd_vce_bkt drop_blk_bkt iwylis_vce_mean changmou drop_vce_range DROP_VCE_MEAN
areaa_ismount aslflag Mean_totmrc age11 isasian ishisp isafro hndpr mean_ovrmou Meanroam hnd_new no_child
webcap_ind model actvsubs uniqsubs retcall_ind rship_age eqp_age totcalls_bkt income_bkt callwait_bkt roam_ind
areaa_iscity areaa_isrural mou6avg woman_ind car_new car_reg car_up credclas_a dwell_a one_model ovrevmean / selection = forward ctable lackfit;
run;
proc logistic data = finaltel2 descending outmodel = dmm;
model churn = AVGMOU AVG3MOU PLCD_VCE_bkt drop_blk_bkt changmou drop_vce_range DROP_VCE_MEAN
areaa_ismount aslflag Mean_totmrc age11 isasian ishisp isafro hndpr mean_ovrmou Meanroam hnd_new no_child
webcap_ind actvsubs uniqsubs retcall_ind rship_age eqp_age totcalls_bkt one_model ovrevmean / ctable lackfit;
score out = dmp;
run;
proc rank data = dmp out = finaldcee groups = 10 ties = mean;
var p_1;
ranks decile;
run;
proc sort data = finaldcee;
by descending p_1;
run;
data testacc;
set dmp;
if f_churn = 0 and i_churn = 0 then out = "True Negative";
else if f_churn = 1 and i_churn = 1 then out = "True Positive";
else if f_churn = 0 and i_churn = 1 then out = "False Positive";
else if f_churn = 1 and i_churn = 0 then out = "False Negative";
run;
Proc freq;
tables out;
run;
