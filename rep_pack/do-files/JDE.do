/*****************************************************************************************
*			Title: Measurement Error Tables
*			Output: Excel workbook with the tables corresponding to Blattman et al (2015) 
*			Date: 7/27/2015
*****************************************************************************************/
clear all
set maxvar 10000

////1. DIRECTORY INFORMATION ////

	//a. Path to change

		* Patryk
			gl UY "C:\Users\pperkowski\Dropbox\STYL Data\STYL Data Posting - final"
		
	//b. Set directory
	
		cd "$UY/output"
	
	//c. Open dataset
	
		use "$UY/data/STYL_Final", clear

//// 2. SURVEYSET AND GLOBALS ////
	
	//a. SURVEYSET
	
		svyset, strata(strata) psu(partid)
	
	// b. SET GLOBALS
 
		* Controls
			gl strata "redlight_p1 redlight_p2 centralmonrovia_p2 claratown_p3 logantown_p3 newkrutown_p3 "
			# delimit ;
			gl base "age_b livepartner_b mpartners_b hhunder15_b 
				famseeoften_b  muslim_b school_b schoolbasin_b 
				literacy_b mathscore_b health_resc_b disabled_b depression_b distress_b
				rel_commanders_b  faction_b warexper_b
				
				cashsumprofit4wp99_b wealth_indexstd_b homeless_b slphungry7dx_b   
				savstock_100p99_b loan50_b loan300_b 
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
			gl base_short "age_b livepartner_b mpartners_b hhunder15_b muslim_b school_b literacy_b mathscore_b health_resc_b  disabled_b cashsumprofit4wp99_b wealth_indexstd_b savstock_100p99_b loan300_b illicit7da_zero_b agricul7da_zero_b nonagwage7da_zero_b allbiz7da_zero_b nonaghigh7da_zero_b faction_b homeless_b slphungry7dx_b drugssellever_b drinkboozeself_b grassdailyuser_b harddrugsdailyuser_b steals_b"
			gl blocks "p1_e3wks p1_e5m p1_e7m p1_e12m p1_e13m p2_e2w_redlight p2_e2w2w_redlight p2_e12m_redlight p2_e13m_redlight p2_e2w_centralmonrovia p2_e2w2w_centralmonrovia p2_e12m_centralmonrovia p2_e13m_centralmonrovia p3_e2w_claratown p3_e5w_claratown p3_e12m_claratown p3_e13m_claratown p3_e2w_logantown p3_e5w_logantown p3_e12m_logantown p3_e13m_logantown p3_e2w_newkrutown p3_e5w_newkrutown p3_e12m_newkrutown p3_e13m_newkrutown"	
			gl rounds "r1 r2 r3 r4 r5 r6"
			gl enumerators "E_1 E_2 E_3 E_4 E_5 E_6 E_7 E_8"

		* Output file
			gl table "JDE"
		exit
		
**********************************************
*************** Main Text Tables *************
**********************************************

/* Table 1 */
/* Description of the study sample */
	/* Loop over baseline covariates, recover mean and sd */
	foreach y in tpassonly cashassonly tpcashass $base_short {
		qui sum `y' if round == 1
		local `y' = r(mean)
		local `y'_sd = r(sd)
	}
	/* Build table, one row at a time */
	preserve
		clear
		foreach y in tpassonly cashassonly tpcashass $base_short {
			local N _N
			local N1 = `N'+1
			qui set obs `N1'
			if (`N1'==1) {
				qui gen var = "`y'"
				qui gen mean = ``y''
				qui gen sd = ``y'_sd'
			}
			if (`N1'~=1) {
				qui replace var = "`y'" in `N1'
				qui replace mean = ``y'' in `N1'
				qui replace sd = ``y'_sd' in `N1'
			}
		}
		/* Export */
		export excel using "$table.xlsx", sheetreplace sheet("T1 raw") firstrow(var)
	restore
/* End of table */
exit

/* Table 2 */
/* Validation sample, totals and attrition */
local i =  1
foreach r in  p1_e5m p1_e7m p1_e12m p1_e13m p2_e2wks p2_e2w2w p2_e12m p2_e13m p3_e12m p3_e13m {
	local r`i' = "`r'"
	/* Number sought at endline*/
	qui count if `r' == 1
		local tot`i' = r(N)
	/* Number assinged to be validated */
	qui count if `r' == 1 & sdv_assigned == 1
		local assigned`i' = r(N)
	/* Number found for validation */
	qui count if `r' == 1 & sdv_conducted == 1
		local val`i' = r(N)
	/* Number not found for survey and validation */
	qui count if `r' == 1 & sdv_assigned == 1 & unfound == 1
		local noel`i' = r(N)
	/* Number not found of validation */
	qui count if `r' == 1 & sdv_assigned == 1 & sdv_conducted == 0 & unfound == 0
		local noval`i' = r(N)
	/* Percent validated */
	local perc`i' = `val`i''/`assigned`i''
	/* Percent validated treatment */
	count if `r' == 1 & sdv_assigned == 1 & treatment == 1
		local t_assigned`i' = r(N)
	count if `r' == 1 & sdv_conducted == 1 & treatment == 1
		local t_val`i' = r(N)
		local t_perc`i' = `t_val`i''/`t_assigned`i''
	/* Percent validated control */
	count if `r' == 1 & sdv_assigned == 1 & treatment == 0
		local c_assigned`i' = r(N)
	count if `r' == 1 & sdv_conducted == 1 & treatment == 0
		local c_val`i' = r(N)
		local c_perc`i' = `c_val`i''/`c_assigned`i''	
	local ++i
}
count if sdv_assigned == 1 & treatment == 1
	local t_assigned = r(N)
count if sdv_conducted == 1 & treatment == 1
	local t_val = r(N)
	local t_perc = `t_val'/`t_assigned'
count if sdv_assigned == 1 & treatment == 0
	local c_assigned = r(N)
count if sdv_conducted == 1 & treatment == 0
	local c_val = r(N)
	local c_perc = `c_val'/`c_assigned'
local I = `i'-1
preserve
	clear
	qui set obs `I'
	qui gen round = ""
	foreach v in tot assigned val noel noval perc t_perc c_perc{
		qui gen `v' = .
	}
	forvalues i = 1/`I' {
		qui replace round = "`r`i''" in `i'
		foreach v in tot assigned val noel noval perc t_perc c_perc{
			qui replace `v' = ``v'`i'' in `i'
		}
	}
	/* Generate row of totals */
	local I1 = `I' + 1
	qui set obs `I1'
	foreach v in assigned val noel noval {
		qui replace `v' = 0 in `I1'
		forvalues i = 1/`I' {
			qui replace `v' = `v' + ``v'`i'' in `I1'
		}
	}
	replace perc = val/assigned in `I1'	
	replace t_perc = `t_perc' in `I1'
	replace c_perc = `c_perc' in `I1'
	export excel using "$table.xlsx", sheetreplace sheet("T2 raw") firstrow(var)
restore
/* End of table */ 
exit


/* Table 3 is located at the end of the do-file (line 910) */
	
/* Table 4, Table 5 */
/* Comparison of Survey and Qualitative validation means at endline, T4 */
/* Survey over-reporting, T5 */ 

/* Set samples */
global sample_all "(control == 1 | tpassigned == 1 | cashassigned == 1)"
global sample_control "(control == 1 )"
global sample_tp "(tpassonly == 1)"
global sample_cash "(cashassonly == 1)"
global sample_both "(tpcashass == 1)"
/* Table 4 */
/* Comparison of survey and qualitative validation means at endline */
	/* Loop over columns */
	local c = 1
	local var_c`c' = "measure"
	foreach x in steal marij gambl homeless video phone sensitive nonsensitive {
		local ++c
		local var_c`c' = "`x'"
		local r = 0
		foreach t in all control tp cash both {
			/* Count observations where we have both qualitative and survey measures */
			qui count if !missing(sdv_`x') & !missing(`x'_sdv_e) & ${sample_`t'}
				local tot_`c' = r(N)
			/* Count observations where measures are equal */
			qui count if sdv_`x' == `x'_sdv_e & !missing(sdv_`x') & !missing(`x'_sdv_e) & ${sample_`t'}
				local same_`c' = r(N)		
			/* Get percent where measures are equal */
			local ++r
			local var_r`r'_c1 = "Percent the same (`t')"
			local var_r`r'_c`c' = `same_`c''/`tot_`c''
			/* Find survey mean */
			qui sum `x'_sdv_e if !missing(sdv_`x') & ${sample_`t'}
				local ++r
				local var_r`r'_c1 = "Survey mean (`t')"
				local var_r`r'_c`c' = r(mean)	
				local ++r
				local var_r`r'_c`c' = r(sd)
			/* Find qualitative mean */
			qui sum sdv_`x' if ${sample_`t'}
				local ++r
				local var_r`r'_c1 = "Qual. mean (`t')"
				local var_r`r'_c`c' = r(mean)
				local ++r
				local var_r`r'_c`c' = r(sd)
		}
		local ++r
		local var_r`r'_c1 = "Observations"
		qui sum `x'_sdv_e if !missing(sdv_`x')
			local var_r`r'_c`c' = r(N)	
	}
	local R = `r'
	local C = `c'
	preserve
		clear
		set obs `R'
		forv c = 1/`C' {
			qui gen `var_c`c'' = ""
			forv r = 1/`R' {
				qui replace `var_c`c'' = "`var_r`r'_c`c''" in `r'
			}
		}
		destring steal marij gambl homeless video phone sensitive nonsensitive, replace
		export excel using "$table.xlsx", sheetreplace sheet("T4 raw") firstrow(var)
	restore
	
/* Table 5 */
/* Survey over-reporting, estimated by the mean difference between survey and validation measures*/
	/* Loop over columns */
	local c = 1
	local var_c`c' = "measure"
	foreach x in steal marij gambl homeless video phone sensitive nonsensitive {
		local ++c
		local var_c`c' = "`x'"
		local r = 0
		foreach t in all control tp cash both {
			/* Test differences */
			local ++r
			local var_r`r'_c1 = "Diff. P-val, no adjustment (`t')"
				qui gen rdif_`x'_`t' =   `x'_sdv_e - sdv_`x'
				qui sum rdif_`x'_`t' if ${sample_`t'}
					local var_r`r'_c`c' = r(mean)	
				local ++r
				qui ttest `x'_sdv_e = sdv_`x' if ${sample_`t'}
					local var_r`r'_c`c' = r(p)
		}
		foreach t in all control tp cash both {		
			/* Test differences */
			local ++r
			local var_r`r'_c1 = "Diff. P-val, no covariates (`t')"
			qui reg `x'_sdv_e $blocks if ${sample_`t'}
					qui predict `x'_blocks_surv_`t' if ${sample_`t'}, resid
				qui reg sdv_`x' $blocks if ${sample_`t'}
					qui predict `x'_blocks_sdv_`t' if ${sample_`t'}, resid
				qui gen rdif_blocks_`x'_`t' =   `x'_blocks_surv_`t' - `x'_blocks_sdv_`t' 
				qui sum rdif_blocks_`x'_`t' if ${sample_`t'}
					local var_r`r'_c`c' = r(mean)	
				local ++r
				qui ttest `x'_blocks_sdv_`t' = `x'_blocks_surv_`t' if ${sample_`t'}
					local var_r`r'_c`c' = r(p)
		}
		foreach t in all control tp cash both {			
			local ++r
			local var_r`r'_c1 = "Diff. P-val, full covariates (`t')"
			qui reg `x'_sdv_e $blocks $base if ${sample_`t'}, r
				qui predict `x'_enum_surv_`t' if ${sample_`t'}, resid
				qui reg sdv_`x' $blocks $enumerators $base if ${sample_`t'}, r
					qui predict `x'_enum_sdv_`t' if ${sample_`t'}, resid
				qui gen rdif_enum_`x'_`t' =  `x'_enum_surv_`t' - `x'_enum_sdv_`t'
				qui sum rdif_enum_`x'_`t' if ${sample_`t'}
					local var_r`r'_c`c' = r(mean)	
				local ++r
				qui ttest `x'_enum_sdv_`t' = `x'_enum_surv_`t' if ${sample_`t'}
					local var_r`r'_c`c' = r(p)	
		}
		local ++r
		local var_r`r'_c1 = "Observations"
		qui sum `x'_sdv_e if !missing(sdv_`x')
			local var_r`r'_c`c' = r(N)	
	}
	local R = `r'
	local C = `c'
	preserve
		clear
		set obs `R'
		forv c = 1/`C' {
			qui gen `var_c`c'' = ""
			forv r = 1/`R' {
				qui replace `var_c`c'' = "`var_r`r'_c`c''" in `r'
			}
		}
		destring steal marij gambl homeless video phone sensitive nonsensitive, replace
		export excel using "$table.xlsx", sheetreplace sheet("T5 raw") firstrow(var)
	restore
/* End of table */
	exit



/* Table 6 */
/* Estimates of treatment effects and treatment effect bias */
	/* Define program for bootstraping*/
	/* First for CBTonly */
		cap  program drop TableA4tp
		program define TableA4tp, rclass 
			qui svy: reg ${Y}_e cashassonly tpassonly tpcashass  ${controls} if unfound==0
			foreach t in tpassonly {
				local b1_`t' = _b[`t']
			}
			qui svy: reg ${Y}_diff cashassonly tpassonly tpcashass ${controls}
			foreach t in tpassonly {
				local b2_`t' = _b[`t']
			}	
			clear results
			scalar def adjustedtheta = `b1_tpassonly'-`b2_tpassonly'
		end
	/* Then for cash */
		cap  program drop TableA4cash
		program define TableA4cash, rclass 
			qui svy: reg ${Y}_e cashassonly tpassonly tpcashass ${controls} if unfound==0
			foreach t in cashassonly {
				local b1_`t' = _b[`t']
			}
			qui svy: reg ${Y}_diff cashassonly tpassonly tpcashass ${controls}
			foreach t in cashassonly {
				local b2_`t' = _b[`t']
			}	
			clear results
			scalar def adjustedtheta = `b1_cashassonly'-`b2_cashassonly'
		end
	/* Then for both */
		cap  program drop TableA4both
		program define TableA4both, rclass 
			qui svy: reg ${Y}_e cashassonly tpassonly tpcashass ${controls} if unfound==0
			foreach t in tpcashass {
				local b1_`t' = _b[`t']
			}
			qui svy: reg ${Y}_diff cashassonly tpassonly tpcashass ${controls}
			foreach t in tpcashass {
				local b2_`t' = _b[`t']
			}	
			clear results
			scalar def adjustedtheta = `b1_tpcashass'-`b2_tpcashass'
		end
		
/* Table 6*/	
/* Only Blocks */
gl controls "${blocks}"
	set seed 12345
	local i = 0
	foreach x in sensitive_sdv steal_sdv marij_sdv gambl_sdv homeless_sdv nonsensitive_sdv video_sdv phone_sdv {
		local ++i
			di "******************************************"
			di "****** ROW `i' of 8 - Blocks *************"
			di "******************************************"
		local var_`i' = "`x'"
		qui svy: reg `x'_e cashassonly tpassonly tpcashass ${controls} if unfound==0
			foreach t in cashassonly tpassonly tpcashass {
					local b1_`t'_`i' = _b[`t']
					local se1_`t'_`i' = _se[`t']
				qui testparm `t'
					local p1_`t'_`i' = r(p)
			}
		local N1_`i' = e(N)
		qui gen insample = e(sample)
		qui svy: reg `x'_diff cashassonly tpassonly tpcashass ${controls}
				foreach t in cashassonly tpassonly tpcashass{
						local b2_`t'_`i' = _b[`t']
						local se2_`t'_`i' = _se[`t']
					qui testparm `t'
						local p2_`t'_`i' = r(p)
				}
		local N2_`i' = e(N)
			preserve
				keep if insample == 1
				global Y "`x'"
				
				bootstrap adjustedtheta, reps(1000): TableA4tp
					local b3_tpassonly_`i' = _b[_bs_1]
					local se3_tpassonly_`i' = _se[_bs_1]
					qui test _bs_1
					local p3_tpassonly_`i' = r(p)
				bootstrap adjustedtheta, reps(1000): TableA4cash
					local b3_cashassonly_`i' = _b[_bs_1]
					local se3_cashassonly_`i' = _se[_bs_1]
					qui test _bs_1
					local p3_cashassonly_`i' = r(p)
				bootstrap adjustedtheta, reps(1000): TableA4both
					local b3_tpcashass_`i' = _b[_bs_1]
					local se3_tpcashass_`i' = _se[_bs_1]
					qui test _bs_1
					local p3_tpcashass_`i' = r(p)
			restore		
			drop insample
			foreach t in cashassonly tpassonly tpcashass {
				foreach z in 1 2 3 {
					/* Format Standard Errors */
					local se`z'_`t'_`i' = round(`se`z'_`t'_`i'',.001)
					/* Occasionally the round function gives output 
					like 1.2340000000000001. Here, we truncate those outputs */
						local dec = ""
						local dec = substr("`se`z'_`t'_`i''",strpos("`se`z'_`t'_`i''","."),.)
						if (strlen("`dec'")>4) local se`z'_`t'_`i' = substr("`se`z'_`t'_`i''",1,strpos("`se`z'_`t'_`i''",".")+3)
						if (strlen("`dec'")==3) local se`z'_`t'_`i' = "`se`z'_`t'_`i''0"
						if (strlen("`dec'")==2) local se`z'_`t'_`i' = "`se`z'_`t'_`i''00"
						if (strlen("`dec'")<2) local se`z'_`t'_`i' = "`se`z'_`t'_`i''000"
					/* Put some brackets the standard errors */
						local se`z'_`t'_`i' = "[`se`z'_`t'_`i'']"
						if (`p`z'_`t'_`i''<=.1) local se`z'_`t'_`i' = "`se`z'_`t'_`i''*"
						if (`p`z'_`t'_`i''<=.05) local se`z'_`t'_`i' = "`se`z'_`t'_`i''*"
						if (`p`z'_`t'_`i''<=.01) local se`z'_`t'_`i' = "`se`z'_`t'_`i''*"
				}
			}
		}
	local  I = `i'
	preserve
		clear
		qui set obs 20
		qui gen var = ""
		forv v = 1/8 {
			qui gen `var_`v'' = ""
			local i = 0
			foreach t in cashassonly tpassonly tpcashass {
				forv b = 1/3 {
					local ++i
					qui replace `var_`v'' = "`b`b'_`t'_`v''" in `i'
					qui replace var = "b`b'_`t'" in `i'
					local ++i
					qui replace `var_`v'' = "`se`b'_`t'_`v''" in `i'
				}
			}
			local ++i
			qui replace var = "Observations" in `i'
			qui replace `var_`v'' = "`N1_`v''" in `i'
			local ++i
			qui replace `var_`v'' = "`N2_`v''" in `i'
		}
		export excel using "${table}.xlsx", firstrow(var) sheet("T6 raw") sheetreplace
	restore
/* End of table */
exit

**********************************************
*************** Appendix Tables **************
**********************************************
	
/* Table A1 */
/* Study sample and treatment assignment by block and phase */ 
	/* Loop over each row (strata) */
	local i = 1
	foreach x in $strata {
		local s`i' = "`x'"
		qui count if `x' == 1 & round == 1
			local totN`i' = r(N)
		qui count if `x' == 1 & round == 1 & tpassonly == 1
			local tpN`i' = r(N)
		qui count if `x' == 1 & round == 1 & cashassonly == 1
			local cashN`i' = r(N)
		qui count if `x' == 1 & round == 1 & tpcashass == 1
			local bothN`i' = r(N)
		qui count if `x' == 1 & round == 1 & control == 1
			local contN`i' = r(N)
		local ++i
	}
	local I = `i' - 1
	preserve
		clear
		/* Create columns to populate */
		qui gen block = ""
		foreach v in total tpN cashN bothN contN tpP cashP bothP contP {
			qui gen `v' = .
		}
		qui set obs `I'
		/* Fill in each row */
		forvalues i = 1/`I' {
			qui replace block = "`s`i''" in `i'
			qui replace total = `totN`i'' in `i'
			qui replace tpN = `tpN`i''  in `i'
			qui replace cashN = `cashN`i'' in `i'
			qui replace bothN = `bothN`i'' in `i'
			qui replace contN = `contN`i'' in `i'
			qui replace tpP = `tpN`i''/`totN`i'' in `i'
			qui replace cashP = `cashN`i''/`totN`i'' in `i'
			qui replace bothP = `bothN`i''/`totN`i'' in `i'
			qui replace contP = `contN`i''/`totN`i'' in `i'
		}
		export excel using "$table.xlsx", sheetreplace sheet("A1 raw") firstrow(var)
	restore
/* End of Table */
exit 	

/* Table A2, A3 */
/* Randomization balance to treatments and to selection into validation */ 
/* Attrition from the endline survey and from validation */ 
/* Note that table A3 is the 4 right-most columns of table A2 in excel. */ 

	local k = 1
	/* Set regression conditions for each column */
	global condition1 "$strata if round == 1, nocons"
	global condition2 "$strata if round == 1, nocons"
	global condition3 "$blocks if p1_e3wks != 1 & p3_e2w != 1 & p3_e5w != 1, nocons cluster(partid)"
	global condition4 "$blocks, nocons cluster(partid)"
	global condition5 "$strata $round if p1_e3wks != 1 & sdv_assigned == 1, nocons cluster(partid)"

	/* Loop over columns */
	foreach y in cashassigned tpassigned sdv_assigned unfound unfound_sdv {
		tempfile a1_col`k'
		if ("`y'"!="cashassigned"&"`y'"!="tpassigned") local treatvars = "cashassonly tpassonly tpcashass"
		qui reg `y' `treatvars' $base_short ${condition`k'}
			/* Retrieve coefficients */
			foreach x in `treatvars' $base_short {
				local b_`x' = _b[`x']
				local se_`x' = _se[`x']
				local p_`x'= 2*ttail(e(df_r)-e(df_m),abs(`b_`x''/`se_`x''))
				/* Format SEs */
					local se_`x' = round(`se_`x'',.001)
					/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
					local dec = ""
					local dec = substr("`se_`x''",strpos("`se_`x''","."),.)
					if (strlen("`dec'")>4) local se_`x' = substr("`se_`x''",1,strpos("`se_`x''",".")+3)
					if (strlen("`dec'")==3) local se_`x' = "`se_`x''0"
					if (strlen("`dec'")==2) local se_`x' = "`se_`x''00"
					if (strlen("`dec'")<2) local se_`x' = "`se_`x''000"
					/* Add asterisks and brackets */
					local se_`x' = "[`se_`x'']"
					if (`p_`x''<=.1) local se_`x' = "`se_`x''*"
					if (`p_`x''<=.05) local se_`x' = "`se_`x''*"
					if (`p_`x''<=.01) local se_`x' = "`se_`x''*"
			}
			local r2 = e(r2)
			local obs = e(N)
		/* Test joint signficance of baseline covariates */
		qui test `treatvars'  $base_short
			local pval = r(p)
		local i = 1
		/* Build column, row by row */
		foreach x in `treatvars' $base_short {
			preserve
				clear
				qui set obs 1
				qui gen var = "`x'"
				qui gen b`k'= `b_`x''
				qui gen se`k' = "`se_`x''"
				qui gen order = `i'
				if (`i'~=1) qui append using `a1_col`k''
				sort order
				qui save `a1_col`k'', replace
			restore
			local ++i
		}
		/* Add N, R2, and the F-test to the bottom of each column */
		preserve
			use `a1_col`k'', clear
			local N _N
			local N1 = `N' + 1
			local N2 = `N' + 2
			local N3 = `N' + 3
			qui set obs `N3'
			qui replace var = "pval" in `N1'
				qui replace b`k' = `pval' in `N1'
				qui replace order = `i' in `N1'
			qui replace var = "R2" in `N2'
				qui replace b`k' = `r2' in `N2'
				qui replace order = `i'+1 in `N2'
			qui replace var = "N" in `N3'
				qui replace b`k' = `obs' in `N3'
				qui replace order = `i'+2 in `N3'
			qui save `a1_col`k'', replace
		restore
		local ++k
	}
	/* Merge columns together and export */
	preserve 
		use `a1_col1', clear
		forvalues k = 2/5 {
			merge 1:1 var using `a1_col`k'', nogen
		}
		replace order = -2 if var == "cashassonly"
		replace order = -1 if var == "tpassonly" 
		replace order =  0 if var == "tpcashass" 
		sort order
		drop order
		export excel using "$table.xlsx", sheetreplace sheet("A2 raw") firstrow(var)
	restore
/* End of table */
exit

* Table C1 is located at the end of the do-file (line 910) */

/* Tables C2 */
/* Estimates of treatment effects and treatment effect bias */
	/* Define program for bootstraping*/
	/* First for CBTonly */
		cap  program drop TableA4tp
		program define TableA4tp, rclass 
			qui svy: reg ${Y}_e cashassonly tpassonly tpcashass  ${controls} if unfound==0
			foreach t in tpassonly {
				local b1_`t' = _b[`t']
			}
			qui svy: reg ${Y}_diff cashassonly tpassonly tpcashass ${controls}
			foreach t in tpassonly {
				local b2_`t' = _b[`t']
			}	
			clear results
			scalar def adjustedtheta = `b1_tpassonly'-`b2_tpassonly'
		end
	/* Then for cash */
		cap  program drop TableA4cash
		program define TableA4cash, rclass 
			qui svy: reg ${Y}_e cashassonly tpassonly tpcashass ${controls} if unfound==0
			foreach t in cashassonly {
				local b1_`t' = _b[`t']
			}
			qui svy: reg ${Y}_diff cashassonly tpassonly tpcashass ${controls}
			foreach t in cashassonly {
				local b2_`t' = _b[`t']
			}	
			clear results
			scalar def adjustedtheta = `b1_cashassonly'-`b2_cashassonly'
		end
	/* Then for both */
		cap  program drop TableA4both
		program define TableA4both, rclass 
			qui svy: reg ${Y}_e cashassonly tpassonly tpcashass ${controls} if unfound==0
			foreach t in tpcashass {
				local b1_`t' = _b[`t']
			}
			qui svy: reg ${Y}_diff cashassonly tpassonly tpcashass ${controls}
			foreach t in tpcashass {
				local b2_`t' = _b[`t']
			}	
			clear results
			scalar def adjustedtheta = `b1_tpcashass'-`b2_tpcashass'
		end
		
/* Table C2, no block controls */
		gl controls ""
		set seed 12345
		local i = 0
	foreach x in sensitive_sdv steal_sdv marij_sdv gambl_sdv homeless_sdv nonsensitive_sdv video_sdv phone_sdv {
		local ++i
			di "******************************************"
			di "****** ROW `i' of 8 - No Adjustment ******"
			di "******************************************"
		local var_`i' = "`x'"
		qui svy: reg `x'_e cashassonly tpassonly tpcashass ${controls} if unfound==0
			foreach t in cashassonly tpassonly tpcashass {
					local b1_`t'_`i' = _b[`t']
					local se1_`t'_`i' = _se[`t']
				qui testparm `t'
					local p1_`t'_`i' = r(p)
			}
		local N1_`i' = e(N)
		qui gen insample = e(sample)
		qui svy: reg `x'_diff cashassonly tpassonly tpcashass ${controls}
				foreach t in cashassonly tpassonly tpcashass{
						local b2_`t'_`i' = _b[`t']
						local se2_`t'_`i' = _se[`t']
					qui testparm `t'
						local p2_`t'_`i' = r(p)
				}
		local N2_`i' = e(N)
			preserve
				keep if insample == 1
				global Y "`x'"
				
				bootstrap adjustedtheta, reps(1000): TableA4tp
					local b3_tpassonly_`i' = _b[_bs_1]
					local se3_tpassonly_`i' = _se[_bs_1]
					qui test _bs_1
					local p3_tpassonly_`i' = r(p)
				bootstrap adjustedtheta, reps(1000): TableA4cash
					local b3_cashassonly_`i' = _b[_bs_1]
					local se3_cashassonly_`i' = _se[_bs_1]
					qui test _bs_1
					local p3_cashassonly_`i' = r(p)
				bootstrap adjustedtheta, reps(1000): TableA4both
					local b3_tpcashass_`i' = _b[_bs_1]
					local se3_tpcashass_`i' = _se[_bs_1]
					qui test _bs_1
					local p3_tpcashass_`i' = r(p)
			restore		
			drop insample
			foreach t in cashassonly tpassonly tpcashass {
				foreach z in 1 2 3 {
					/* Format Standard Errors */
					local se`z'_`t'_`i' = round(`se`z'_`t'_`i'',.001)
					/* Occasionally the round function gives output 
					like 1.2340000000000001. Here, we truncate those outputs */
						local dec = ""
						local dec = substr("`se`z'_`t'_`i''",strpos("`se`z'_`t'_`i''","."),.)
						if (strlen("`dec'")>4) local se`z'_`t'_`i' = substr("`se`z'_`t'_`i''",1,strpos("`se`z'_`t'_`i''",".")+3)
						if (strlen("`dec'")==3) local se`z'_`t'_`i' = "`se`z'_`t'_`i''0"
						if (strlen("`dec'")==2) local se`z'_`t'_`i' = "`se`z'_`t'_`i''00"
						if (strlen("`dec'")<2) local se`z'_`t'_`i' = "`se`z'_`t'_`i''000"
					/* Put some brackets the standard errors */
						local se`z'_`t'_`i' = "[`se`z'_`t'_`i'']"
						if (`p`z'_`t'_`i''<=.1) local se`z'_`t'_`i' = "`se`z'_`t'_`i''*"
						if (`p`z'_`t'_`i''<=.05) local se`z'_`t'_`i' = "`se`z'_`t'_`i''*"
						if (`p`z'_`t'_`i''<=.01) local se`z'_`t'_`i' = "`se`z'_`t'_`i''*"
				}
			}
		}
	local  I = `i'
	preserve
		clear
		qui set obs 20
		qui gen var = ""
		forv v = 1/8 {
			qui gen `var_`v'' = ""
			local i = 0
			foreach t in cashassonly tpassonly tpcashass {
				forv b = 1/3 {
					local ++i
					qui replace `var_`v'' = "`b`b'_`t'_`v''" in `i'
					qui replace var = "b`b'_`t'" in `i'
					local ++i
					qui replace `var_`v'' = "`se`b'_`t'_`v''" in `i'
				}
			}
			local ++i
			qui replace var = "Observations" in `i'
			qui replace `var_`v'' = "`N1_`v''" in `i'
			local ++i
			qui replace `var_`v'' = "`N2_`v''" in `i'
		}
		export excel using "${table}.xlsx", firstrow(var) sheet("C2 raw") sheetreplace
	restore
/* End of table */ 	
exit

/* Table C3*/
/* Estimates of treatment effects and treatment effect bias */
	/* Define program for bootstraping*/
	/* First for CBTonly */
		cap  program drop TableA4tp
		program define TableA4tp, rclass 
			qui svy: reg ${Y}_e cashassonly tpassonly tpcashass  ${controls} if unfound==0
			foreach t in tpassonly {
				local b1_`t' = _b[`t']
			}
			qui svy: reg ${Y}_diff cashassonly tpassonly tpcashass ${controls}
			foreach t in tpassonly {
				local b2_`t' = _b[`t']
			}	
			clear results
			scalar def adjustedtheta = `b1_tpassonly'-`b2_tpassonly'
		end
	/* Then for cash */
		cap  program drop TableA4cash
		program define TableA4cash, rclass 
			qui svy: reg ${Y}_e cashassonly tpassonly tpcashass ${controls} if unfound==0
			foreach t in cashassonly {
				local b1_`t' = _b[`t']
			}
			qui svy: reg ${Y}_diff cashassonly tpassonly tpcashass ${controls}
			foreach t in cashassonly {
				local b2_`t' = _b[`t']
			}	
			clear results
			scalar def adjustedtheta = `b1_cashassonly'-`b2_cashassonly'
		end
	/* Then for both */
		cap  program drop TableA4both
		program define TableA4both, rclass 
			qui svy: reg ${Y}_e cashassonly tpassonly tpcashass ${controls} if unfound==0
			foreach t in tpcashass {
				local b1_`t' = _b[`t']
			}
			qui svy: reg ${Y}_diff cashassonly tpassonly tpcashass ${controls}
			foreach t in tpcashass {
				local b2_`t' = _b[`t']
			}	
			clear results
			scalar def adjustedtheta = `b1_tpcashass'-`b2_tpcashass'
		end	
		
/* Table C3,  Baseline and blocks */
gl controls "${base} ${blocks}"
	set seed 12345
	local i = 0
	foreach x in sensitive_sdv steal_sdv marij_sdv gambl_sdv homeless_sdv nonsensitive_sdv video_sdv phone_sdv {
		local ++i
			di "******************************************"
			di "****** ROW `i' of 8 - Blocks and BL ******"
			di "******************************************"
		local var_`i' = "`x'"
		qui svy: reg `x'_e cashassonly tpassonly tpcashass ${controls} if unfound==0
			foreach t in cashassonly tpassonly tpcashass {
					local b1_`t'_`i' = _b[`t']
					local se1_`t'_`i' = _se[`t']
				qui testparm `t'
					local p1_`t'_`i' = r(p)
			}
		local N1_`i' = e(N)
		qui gen insample = e(sample)
		qui svy: reg `x'_diff cashassonly tpassonly tpcashass ${controls}
				foreach t in cashassonly tpassonly tpcashass{
						local b2_`t'_`i' = _b[`t']
						local se2_`t'_`i' = _se[`t']
					qui testparm `t'
						local p2_`t'_`i' = r(p)
				}
		local N2_`i' = e(N)
			preserve
				keep if insample == 1
				global Y "`x'"
				
				bootstrap adjustedtheta, reps(1000): TableA4tp
					local b3_tpassonly_`i' = _b[_bs_1]
					local se3_tpassonly_`i' = _se[_bs_1]
					qui test _bs_1
					local p3_tpassonly_`i' = r(p)
				bootstrap adjustedtheta, reps(1000): TableA4cash
					local b3_cashassonly_`i' = _b[_bs_1]
					local se3_cashassonly_`i' = _se[_bs_1]
					qui test _bs_1
					local p3_cashassonly_`i' = r(p)
				bootstrap adjustedtheta, reps(1000): TableA4both
					local b3_tpcashass_`i' = _b[_bs_1]
					local se3_tpcashass_`i' = _se[_bs_1]
					qui test _bs_1
					local p3_tpcashass_`i' = r(p)
			restore		
			drop insample
			foreach t in cashassonly tpassonly tpcashass {
				foreach z in 1 2 3 {
					/* Format Standard Errors */
					local se`z'_`t'_`i' = round(`se`z'_`t'_`i'',.001)
					/* Occasionally the round function gives output 
					like 1.2340000000000001. Here, we truncate those outputs */
						local dec = ""
						local dec = substr("`se`z'_`t'_`i''",strpos("`se`z'_`t'_`i''","."),.)
						if (strlen("`dec'")>4) local se`z'_`t'_`i' = substr("`se`z'_`t'_`i''",1,strpos("`se`z'_`t'_`i''",".")+3)
						if (strlen("`dec'")==3) local se`z'_`t'_`i' = "`se`z'_`t'_`i''0"
						if (strlen("`dec'")==2) local se`z'_`t'_`i' = "`se`z'_`t'_`i''00"
						if (strlen("`dec'")<2) local se`z'_`t'_`i' = "`se`z'_`t'_`i''000"
					/* Put some brackets the standard errors */
						local se`z'_`t'_`i' = "[`se`z'_`t'_`i'']"
						if (`p`z'_`t'_`i''<=.1) local se`z'_`t'_`i' = "`se`z'_`t'_`i''*"
						if (`p`z'_`t'_`i''<=.05) local se`z'_`t'_`i' = "`se`z'_`t'_`i''*"
						if (`p`z'_`t'_`i''<=.01) local se`z'_`t'_`i' = "`se`z'_`t'_`i''*"
				}
			}
		}
	local  I = `i'
	preserve
		clear
		qui set obs 20
		qui gen var = ""
		forv v = 1/8 {
			qui gen `var_`v'' = ""
			local i = 0
			foreach t in cashassonly tpassonly tpcashass {
				forv b = 1/3 {
					local ++i
					qui replace `var_`v'' = "`b`b'_`t'_`v''" in `i'
					qui replace var = "b`b'_`t'" in `i'
					local ++i
					qui replace `var_`v'' = "`se`b'_`t'_`v''" in `i'
				}
			}
			local ++i
			qui replace var = "Observations" in `i'
			qui replace `var_`v'' = "`N1_`v''" in `i'
			local ++i
			qui replace `var_`v'' = "`N2_`v''" in `i'
		}
		export excel using "${table}.xlsx", firstrow(var) sheet("C3 raw") sheetreplace
	restore
exit


**********************************************
********* Tables by behavior/evidence ********
************  Table 3 and Table C1  **********
**********************************************
			
/* Reshape to long */
*********************
gen assignment = "Control" if control
replace assignment = "CBT Only" if tpassonly
replace assignment = "Cash Only" if cashassonly
replace assignment = "CBT & Cash" if tpcashass
keep partid sdv_* *_code *_sdv_diff assignment phase $base $blocks
	drop sdv_assigned sdv_econactiv sdv_profits sdv_conducted sdv_sensitive sdv_nonsensitive sdv_all sdv_enum
qui keep if !missing(sdv_steal) | !missing(sdv_marij) | !missing(sdv_homeless)| !missing(sdv_gambl)| !missing(sdv_phone)| !missing(sdv_video)

gen evcode = ""
gen positivecode = .
gen sdv_diff = .
local N = _N
set obs `=`N'*6'
	replace evcode = steal_code if _n <= `N'
	replace positivecode = sdv_steal if _n <= `N'
	replace sdv_diff = steal_sdv_diff if _n <= `N'
	gen steal_dum = ( _n <= `N' )
	local j = 0
	foreach x in marij gambl homeless video phone  {
		local ++j
		forv i = 1/`N' {
			foreach z in partid phase assignment $base $blocks {
				qui replace `z' = `z'[`i'] in `=`j'*`N'+`i''
			}
			qui replace evcode = `x'_code[`i'] in `=`j'*`N'+`i''
			qui replace positivecode = sdv_`x'[`i'] in `=`j'*`N'+`i''
			qui replace sdv_diff = `x'_sdv_diff[`i'] in `=`j'*`N'+`i''

		}
		qui gen `x'_dum = (( _n > `=`N'*`j'' ) & ( _n <= `=`N'*(`j'+1)' ))
	}
	keep evcode positivecode sdv_diff *_dum phase assignment $base $blocks
	gen phase2 = phase == 2
	gen phase3 = phase == 0
	drop phase
	
	foreach x in steal_dum marij_dum homeless_dum gambl_dum phone_dum {
		qui gen `x'_poscode = `x' * positivecode
	}	

split evcode, parse(",")
la def evcodes 1 "Direct question" 2 "Indirect question" 3 "Story/scenario" 4 "Witnessed/Found evidence" 5 "Volunteered info" 6 "3rd Party Confirmed" 7 "Deduced from other knowledge" 8 "Unclear how asked"
gen evnum = 0 
	la var evnum "Number of pieces of evidence"
gen source_respondent = 0
	la var source_respondent "Evidence is based on respondent's statements"
gen source_external = 0
	la var source_external "Evidence is physical or a 3rd party account"
forv j = 1/8 {
	qui gen ev`j' = 0
}
forv i = 1/3 {
	qui destring evcode`i', replace
		/* Combine found ev and witness */
		replace evcode`i' = 4 if evcode`i' == 5
		/* Combine unclear, unprompted, and deduced */
		replace evcode`i' = 8 if evcode`i'==6
		replace evcode`i' = 8 if evcode`i'==9
		/* Fill in gaps */
		replace evcode`i' = 5 if evcode`i' == 7
		replace evcode`i' = 6 if evcode`i' == 8
	qui la val evcode`i' evcodes
	qui replace evnum = evnum + 1 if !missing(evcode`i')
	qui replace source_respondent = 1 if inlist(evcode`i',1,2,3,6)
	qui replace source_external = 1 if inlist(evcode`i',4,5)
	forv j = 1/6 {
		qui replace ev`j' = 1 if evcode`i' == `j'
	}
}
ren ev1 ev_directQ
	la var ev_directQ "Evidence: Direct question"
ren ev2 ev_indirectQ
	la var ev_indirectQ "Evidence: Indirect question"
ren ev3 ev_story
	la var ev_story "Evidence: Story or scenario"
ren ev4 ev_witness
	la var ev_witness "Evidence: Witnessed activity/Observed physical evidence"
ren ev5 ev_3rdparty
	la var ev_3rdparty "Evidence: 3rd party account of respondent's activity"
ren ev6 ev_other
	la var ev_other "Evidence: Inferred, unprompted, or unclear prompt"

drop if positivecode == .
exit

/* Table 3 */
/* Evidentiary methods reported by validators, by behavior */
/* Count by number */
forv i = 1/3 {
	count if evnum == `i'
		local total`i' = r(N)
} 
foreach a in steal marij gambl homeless video phone {
	forv i = 1/3 {
	count if evnum == `i' & `a'_dum
		local `a'`i' = r(N)
	}
}

local sample1 = "positivecode != ."
local sample2 = "positivecode == 0"
local sample3 = "positivecode == 1"
local c = 0
local n = 0
foreach a in steal marij gambl homeless video phone {
	local ++n
	sum evnum if `a'_dum 
	local evnum`n' = r(mean)
	dis `evnum`n''
	} 

forv s = 1/3 {
	local ++c
	local r = 0
	foreach a in steal marij gambl homeless video phone {
		local ++r
		local r`r'_c`c' = "`a'"
	}
	local name`c' = "activity_samp`s'"
	local ++c
	local r = 0
	foreach a in steal marij gambl homeless video phone {
		local ++r
		qui count if `a'_dum & `sample`s''
			local r`r'_c`c' = r(N)
	}
	local name`c' = "total_samp`s'"
	forv e = 1/6 {
		local ++c
		local r = 0
		foreach a in steal marij gambl homeless video phone {
			local ++r
			local activity`r' = "`a'"
			qui count if `a'_dum & `sample`s'' & (evcode1 == `e' | evcode2 == `e' | evcode3 == `e')
				local r`r'_c`c' = r(N)
		}
		local name`c' = "ev`e'_samp`s'"
	}
}
local C = `c'
local R = `r'
preserve
	clear
	qui set obs `R'
	forv c = 1/`C' {
		qui gen `name`c'' = ""
		forv r = 1/`R' {
			qui replace `name`c'' = "`r`r'_c`c''" in `r'
		}
	}
	destring total* ev*, replace
	forv s = 1/3 {
		qui rename ev1_samp`s' directQ_samp`s'
		qui rename ev2_samp`s' indirectQ_samp`s'
		qui rename ev3_samp`s' story_samp`s'
		qui rename ev4_samp`s' witness_samp`s'
		qui rename ev5_samp`s' thirdparty_samp`s'
		qui rename ev6_samp`s' other_samp`s'
	}
	forv s = 1/3 {
		foreach a in directQ indirectQ story witness thirdparty other {
			qui replace `a'_samp`s' = `a'_samp`s'/total_samp`s'
		}
	}
	xpose, clear varname
	gen ev_mean = ""
	forv i = 1/6 {
		replace ev_mean = "`evnum`i''" in `i'
	}
	export excel using "$table.xlsx", firstrow(var) sheet("T3 raw") sheetreplace
restore
/* End of table */
exit

/* Table C1 */
/* Survey under-reporting and over-reporting by evidence type */
gen source_noexternal = source_external == 0 if !missing(source_external)

local r = 0
foreach a in steal marij homeless gambl phone video {
	local ++r
	local c = 1
	local colname`c' = "var_under"
	local r`r'_c`c' = "`a'"
	/* Count overreporting */
	foreach e of varlist source_external source_noexternal {
		local ++c
		local colname`c' = "`e'_under"
		qui count if `a'_dum & `e' & sdv_diff == -1
			local r`r'_c`c' = r(N)
	}
	local ++c
	local colname`c' = "var_over"
	local r`r'_c`c' = "`a'"
	/* Count overreporting */
	foreach e of varlist source_external source_noexternal {
		local ++c
		local colname`c' = "`e'_over"
		qui count if `a'_dum & `e' & sdv_diff == 1
			local r`r'_c`c' = r(N)
	}
}
local C = `c'
local R = `r'
preserve
	clear
	qui set obs `R'
	forv c = 1/`C' {
		qui gen `colname`c''`s' = ""
		forv r = 1/`R' {
			qui replace `colname`c''`s' = "`r`r'_c`c''" in `r'
		}
	}
	sxpose, clear firstnames
	export excel using "$table.xlsx", firstrow(varla) sheet("C1 raw") sheetmodify
	restore
/* End of Table */ 
exit
