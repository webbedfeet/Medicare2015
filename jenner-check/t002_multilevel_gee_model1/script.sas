/* mock input standing in for sh026544.project4_hrr_end15 */
libname sh026544 ".";
data sh026544.project4_hrr_end15;
  do hrr = 1 to 6;
    do i = 1 to 8;
      bene_id = hrr*100 + i;
      male = (mod(i,2)=0);
      race = 1 + mod(i+hrr,3);
      agecat = 1 + mod(i,4);
      personyrs = 1 + mod(i*hrr,3)/2;
      tka = (mod(i*7+hrr*3, 10) < agecat);
      output;
    end;
  end;
  drop i;
run;

data proj4_hrr_end15;
	set sh026544.project4_hrr_end15;
	ltime = log(personyrs);
run;

/* Age, sex, race (Model 1)*/
proc genmod data=proj4_hrr_end15;
	class male race(ref='1') bene_id hrr agecat;
	model tka = agecat*male race*male / dist=poisson offset=ltime;
	repeated subject=bene_id(hrr)/ corr=exch corrw;
	output out=mod1_out pred=Predicted;
run;
