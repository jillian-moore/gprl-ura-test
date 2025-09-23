/****************************************************************************
* 			Title: STYL Westfall-Young (RI-based) adjusted p-values
*			Code adapted from Casey, Glennerster & Miguel (2012)
*			Date:  Fall 2016
*			Notes: This code runs the randomization inferenced-based version
*			of the Westfall-Young (1993) step-down procedure to adjust p-values
*			for multiple comparisons. In the paper, we perform many of these adjustments
*			both across and within families. To get each of these sets of p-values,
* 			change the local y on line 69 to any of list of locals beginning on
*			line 74. The p-values produced by the code may be a few thousands of 
*			a decimal place off because of the re-randomization, but this should not
*			affect the level of statistical significance. Each adjustment takes a few hours 
* 			to run.
*****************************************************************************/
 
////1. DIRECTORY INFORMATION ////

	//a. Path to change 
			* Patryk
			gl UY "C:\Users\pperkowski\Dropbox\STYL DATA\STYL Data Posting - Final"
			cd "$UY"
		
	//c. Open dataset
		clear all
		set maxvar 27000
		set matsize 10000

		use "data/STYL_Final", clear

//// 3. SURVEYSET, PROGRAMS AND GLOBALS ////
	
	//a. SET SURVEY

	svyset, strata(strata) psu(partid)
	
	//b. SET GLOBALS
		gl cohorts "redlight_p1 redlight_p2 centralmonrovia_p2 redlight_p3 centralmonrovia_p3 claratown_p3 logantown_p3 newkrutown_p3 "
			gl strata "I.tp_strata_alt I.cg_strata"
			
			# delimit ;
			gl base "age_b livepartner_b mpartners_b hhunder15_b 
				famseeoften_b  muslim_b school_b schoolbasin_b 
				literacy_b mathscore_b health_resc_b disabled_b depression_b distress_b
				rel_commanders_b  faction_b warexper_b
				
				profitsump99avg7d_b wealth_indexstd_b homeless_b slphungry7dx_b   
				savstockp99_b loan50_b loan300_b
				
				illicit7da_zero_b agricul7da_zero_b nonagwage7da_zero_b allbiz7da_zero_b 
				nonaghigh7da_zero_b agriculeveramt_b nonagbizeveramt_b nonaghigheveramt_b 
				
				drugssellever_b drinkboozeself_b druggrassself_b grassdailyuser_b 
				harddrugsever_b harddrugsdailyuser_b 
				
				steals_b stealnb_nonviol_b stealnb_felony_b  
				disputes_all_b
				asbhostil_b 
				
				conscientious_b neurotic_b grit_b rewardresp_b locuscontr_b 
				impulsive_b selfesteem_b
				
				patient_game_real_b inconsistent_game_resc_b risk_game_resc_b
				timedecl_b riskdecl_b
				
				cognitive_score_b ef_score_b";

			# delimit cr;

* Begin program loop through each set of adjustments
# delimit ;
foreach y in main  {  /* Change this to any of the Y_* below to adjust within those variables */; 
	foreach term in st lt {;
			
			* Variable list must be here to update properly when we add;
			* components that are only available for one endline term;
			local Y_main fam_econ fam_asb mech_allexceptef;
			local Y_mech timepref selfcontrolnolo fam_identity fam_mental fam_substance fam_network;
			local Y_asb  drugssellever stealnb disputes_all_z carryweapon arrested asbhostilstd domabuse_z;
			local Y_econ profitsump99avg7d wealth_indexstd cstot2wusd savstockp99 homeless  houravg7d;
			local Y_tp timepref_p timepref_t;
			local Y_sc impulsivestd  conscientiousstd gritstd rewardrespstd;
			local Y_id violatt appearanceindex;
			local Y_mental fam_mental_pos fam_mental_dep;
			local Y_substance drinkboozeever grassever harddrugsever;
			local Y_network  peerqualitystd famsupportindex rel_commanders patronlvl;
			local Y_all fam_econ fam_asb timepref selfcontrolnolo fam_identity fam_mental fam_substance fam_network;
			local Y_mech_ef timepref selfcontrolnolo fam_identity fam_mental fam_substance fam_network ef_score;
			local Y_mech_sctp sctp fam_identity fam_mental fam_substance fam_network;
			local Y_mech_scef timepref scef fam_identity fam_mental fam_substance fam_network;
			local Y_mech_sctpef sctpef fam_identity fam_mental fam_substance fam_network;
			
			* Add components that are only available for one endline term;
			foreach var in bizexptotp99 bizstocktotp99 prosocialindex {;
				local `var' `var';
			};

			if ("`term'" == "st" & "`y'"== "econ") {;				
						local Y_`y' `Y_`y'' `bizexptotp99';
				};
			if ("`term'" == "lt" & "`y'"== "econ") {;				
						local Y_`y' `Y_`y'' `bizstocktotp99';
				};
			if ("`term'" == "lt" & "`y'"== "id") {;				
						local Y_`y' `Y_`y'' `prosocialindex';
				};

		use "data/STYL_Final.dta", clear;

		* generate variables to store actual and simulated t-stats/p-vals ;
		local counter = 1;
		local round_st "round==1";
		local round_lt "round==5";
		local g 0;
		gen str20 varname = "";
		gen str20 group = "";
		gen float tstat = .;
		gen float act_pval = .;
		gen float tstatsim = .;
		gen float pvalsim = .;
		gen float pvals = .;

		* run the original regressions for all of the different outcomes tested and store the actual (observed) p-vals/t-stats;
		foreach group in tpassonly cashassonly tpcashass  {;
			local ++g;
			foreach lhsvar in  `Y_`y'' {;
				quietly reg `lhsvar'_`term' tpassonly cashassonly tpcashass ${base} ${strata} if `round_`term'' & unfound_wave == 0, r;	
				quietly replace tstat = abs(_b[`group']/_se[`group']) in `counter';
				quietly replace act_pval = 2*ttail(e(N),abs(tstat)) in `counter';
				quietly replace varname = "`lhsvar'" in `counter';
				quietly replace group = "`group'" in `counter';
				local `lhsvar'_`g'_ct_0 = 0;
				local counter = `counter' + 1;
				};
			};

		* sort the p-vals by the actual (observed) p-vals (this will reorder some of the obs, but that shouldn't matter);
		gsort act_pval;
		local endvar = `counter' - 1;

		gen group_n = .;
		replace group_n=1 if group=="tpassonly";
		replace group_n=2 if group=="cashassonly";
		replace group_n=3 if group=="tpcashass";

		* generate the variable that will contain the simulated (placebo) treatments;
		gen byte sim_tpassonly = .;
		gen byte sim_cashassonly = .;
		gen byte sim_tpcashass = .;
		gen float simtreatment_uni = .;
		local count = 1;

		* run 10,000 iterations of the simulation, record results in p-val storage counters;
		while `count' <= 10000 {;
		* in this section we assign the placebo treatments and run regressions using the placebo treatments;
			quietly replace simtreatment_uni = uniform();
			quietly replace sim_tpassonly = inrange(simtreatment_uni,0,.25);
			quietly replace sim_cashassonly = inrange(simtreatment_uni,.25,.5);
			quietly replace sim_tpcashass = inrange(simtreatment_uni,.5,.75);
			quietly replace tstatsim = .;
			quietly replace pvalsim = .;
			foreach lhsvar of numlist 1/`endvar' {;
				local depvar = varname[`lhsvar'];
				local group = group[`lhsvar'];
				quietly reg `depvar'_`term' sim_tpassonly sim_cashassonly sim_tpcashass ${base} ${strata} if `round_`term'' & unfound_wave == 0, r;	
				quietly replace tstatsim = abs(_b[sim_`group']/_se[sim_`group']) in `lhsvar';
				quietly replace pvalsim = 2*ttail(e(N),abs(tstatsim)) in `lhsvar';
				};
		* in this section we perform the "step down" procedure that replaces simulated p-vals with the minimum of the set of simulated p-vals associated with outcomes that had actual p-vals greater than or equal to the one being replaced.  For each outcome, we keep count of how many times the ultimate simulated p-val is less than the actual observed p-val.;
			local countdown = `endvar';
			while `countdown' >= 1 {;
				quietly replace pvalsim = min(pvalsim,pvalsim[_n+1]) in `countdown';
				local depvar = varname[`countdown'];
				local group_n = group_n[`countdown'];
				if pvalsim[`countdown'] <= act_pval[`countdown'] {;
					local `depvar'_`group_n'_ct_0 = ``depvar'_`group_n'_ct_0' + 1;
					};
				local countdown = `countdown' - 1;
				};
			local count = `count' + 1;
			};

		* perform the final adjustment that ensures that the ordering to adjusted p-vals is the same as the original ordering of actual p-vals.;
		foreach lhsvar of numlist 1/`endvar' {;
			local depvar = varname[`lhsvar'];
			local group_n = group_n[`lhsvar'];
			quietly replace pvals = max(round(``depvar'_`group_n'_ct_0'/10000,.001), pvals[`lhsvar'-1]) in `lhsvar';
			};

		sort group varname;
		keep if varname!="";
		keep varname group act_pval pvals;
		gen term = "`term'";

		tempfile f_`term';
		save "`f_`term''";	
	};

use "`f_st'", clear;
set obs `=_N+1';
append using "`f_lt'";

save "output/AER/WY P-values - Final/WY RI - `y'.dta", replace;
};
