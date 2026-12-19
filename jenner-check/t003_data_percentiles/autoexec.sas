options obs=100; /* cap input rows for the captured run */

/* stand-in for the prepared finaltel1 table: 60 synthetic rows with the five data-usage columns the script reads */
data finaltel1;
do i = 1 to 60;
  x = mod(i*37, 101) / 100;
  y = mod(i*53, 97) / 97;
  z = mod(i*29, 89) / 89;
  opk_dat_mean = 20*y;
  blck_dat_MEAN = 2*z;
  datovr_mean = 3*z;
  datovr_Range = 9*x;
  drop_dat_mean = 3*x;
  output;
end;
drop i x y z;
run;
