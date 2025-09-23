/****************************************************************************
* 			Title: STYL Construction Files
*			Output: 
*			Date:   
*****************************************************************************/
 
////1. DIRECTORY INFORMATION ////

	//a. Path to change		
	
		* Patryk
		gl UY "C:\Users\pperkowski\Dropbox\STYL DATA\STYL Data Posting - Final"
			
	//b. Set directory
	
		cd "$UY/output/AER"
		
	//c. Open dataset
		clear all
		set maxvar 27000
		use "$UY/data/STYL_Final", clear

//// 3. SURVEYSET, PROGRAMS AND GLOBALS ////
	
	//a. SET SURVEY

	svyset, strata(strata) psu(partid)
	
	//b. SET GLOBALS
 
		* Controls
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
			
			gl dvs_t1 "fam_econ fam_asb mech_allexceptef timepref selfcontrolnolo fam_identity fam_mental fam_substance fam_network";
			gl dvs_t2 "fam_asb drugssellever stealnb disputes_all_z carryweapon arrested asbhostilstd domabuse_z";
			gl dvs_t3 "fam_econ cstot2wusd profitsump99avg7d wealth_indexstd savstockp99 bizexptotp99 bizstocktotp99 houravg7d homeless  victimany";
			gl dvs_t4 "timepref timepref_p timepref_t";
			gl dvs_t5 "selfcontrolnolo impulsivestd  conscientiousstd gritstd rewardrespstd";
			gl dvs_t6 "fam_identity violatt appearanceindex prosocialindex";
			gl dvs_t7 "fam_mental fam_mental_pos fam_mental_dep";
			gl dvs_t8 "fam_substance drinkboozeever grassever harddrugsever";
			gl dvs_t9 "fam_network peerqualitystd famsupportindex rel_commanders patronlvl";
			gl dvs_t13 "fam_mental fam_mental_pos selfesteemstd wellbeing locuscontrstd neuroticstd  fam_mental_dep distress depression";
			gl dvs_t10 "personalitystdg1 personalitystdle1 violatt_g1 violatt_le1";
			gl dvs_d7 "personalitystd timepref ef_score	sctp scef sctpef";
			
						
			gl dvs_d1 " fam_asb
					drugssellever 
					stealnb 
						stealtakethingsx stealmistakecorrx stealscrapex stealpickpocketx 
						stealscamx stealblackdeedx stealmuggerx stealarmedrobx 
					disputes_all_z 
						fightsmlneigh fightbigneigh fightphys fightweapon fightsmlleader 
						fightbigleader fightsmlpolice fightbigpolice fine			
					carryweapon 
					arrested 
					asbhostilstd
					badreact_resc badadvice_resc hardjokes_resc baddestroy_resc cheat_resc 		
								troublesome_resc frustrated_resc threaten_resc takethings_resc 												
								selfdiscipline_resc asb_reactlose_resc asb_reacthit_resc 					
								asb_reactdefend_resc asb_reacttease_resc asb_proontop_resc 						
								asb_provandalize_resc asb_procompetitor_resc asb_prophysforce_resc 				
								asb_procuss_resc
					domabuse_z
						maccuse_resc mthreat_resc minsult_resc mhit_resc
					";
											
			gl dvs_d2 "selfcontrolnolo
						impulsivestd 
							bimpls_buy_resc bimpls_act_resc bimpls_talk_resc bimpls_squirm_resc bimpls_concentrate_resc 
							bimpls_present_resc bimpls_control_resc time_decl_regretspend_resc
						conscientiousstd
							cnsc_prepare_resc cnsc_details_resc cnsc_doitright_resc cnsc_plans_resc 
							cnsc_getby_resc cnsc_work_resc cnsc_shirk_resc cnsc_complete_resc
						gritstd 
							prsv_overcome_resc prsv_ambitious_resc prsv_discourage_resc prsv_achieveimp_resc 
							prsv_driven_resc prsv_changeplan_resc prsv_achievenoimp_resc
						rewardrespstd 
							bas_goallout_resc bas_noholds_resc bas_doforfun_resc bas_keepatit_resc bas_feelexcite_resc 
							bas_seeopp_resc bas_feelstrongly_resc bas_wincontest_resc"; 
			
			gl dvs_d3 "timepref
						 timepref_p
							patient_game_real
							patient_game_decl
							d_rate
							timedecl_p
								time_decl_patienceladder time_decl_patient_resc time_decl_saveproblems_resc
						  timepref_t
							inconsistent_game_real 
							inconsistent_game_decl
							inconsistent_rate_dsct
							timedecl_t
								time_decl_spendquick time_decl_celebrate th_avdmnywstingfrnds_resc 
					  timepref_real";
					  
			gl dvs_d4 "fam_identity
						violatt
							attviolencestd 
								nvstrangerrob nvowetakesthg nvknowncriminal nvstorekeeperpunish_resc nvkillstore_resc 
								nvbeatwoman nvdestroyproperty nvstealfriendsgirl nvcorruptleaderbeaten nvbeatwife nvgirlrape
							attcriminalitystd 
								attstchinamanbeat attstblackmoney attstnightops_resc attsttaxiwallet 
								attstmoneydroptake attstfamilylec attstmoneybagtake attstmoneyhangtake 
								attstroomvaluablestake attselfdrugsell attstknownindiv attstifreturn
							politicalviolstd 
								pvhypdemstpaid  pvhyppalpaid pvhyppalpaid200ld 
								pvhypdemstpaidwcheat pvhyppalpaidwcheat
								pvhyppalpaid200ldwcheat
						appearanceindex
							clothescond_resc shoecond_resc breath_resc cleanface_resc 
							hair_resc fingernails_resc
						prosocialindex
							groups 
							groupleadindex
								leader bigman groupcommleader startgroup_resc
							publicgoodcontrnumb 
							trustindex
								trustrelatives_resc trusttleader_resc trustngos_resc trustipal_resc";

							
			gl dvs_d5 " fam_mental
							fam_mental_pos
								selfesteemstd
									se_satisfied_resc  se_useless_resc se_fail_resc se_respect_resc 
									se_goodperson_resc se_good4nothing_resc se_bizwell_resc se_notproud_resc
								wellbeing
									laddernow
									subwellbeing
										happiness satisfaction health
									relwellbeing
										ladderrich ladderresp ladderpower ladderaccess
								locuscontrstd
									lc_choicesfuture_resc lc_nocontrol_resc lc_bizluck_resc lc_tryhard_resc 
									lc_planswork_resc lc_badluck_resc lc_peoplestreets_resc lc_success_resc
								neuroticstd
									nrtc_sad_resc nrtc_worry_resc nrtc_threaten_resc nrtc_offend_resc 
									nrtc_stress_resc nrtc_disturb_resc nrtc_relax_resc nrtc_bother_resc
							fam_mental_dep
								depression
									baddo_resc badhear_resc badsad_resc badtired_resc badeat_resc badimportant_resc
								distress
									thinkbad_resc baddream_resc badagain_resc badbody_resc  badaway_resc badtalk_resc 
									badspoiled_resc badfrust_resc badspirit_resc baddry_resc badsat_resc badburn_resc	
					subabuse
							drinkboozeever grassever harddrugsever
					socialnetwork
						peerqualitystd 
							peerschool peercommmtg peerchurch peerwork peerbusiness peersave 
							peertrust peershare peercheer peerguard
							peerbeg_resc peerdrunk_resc peerdrugs_resc peerpickpocket_resc 
							peerburglary_resc  peerrobbers_resc peergamble_resc peerexcom_resc 
							peercomdr_resc peersmallpal_resc peerbigpal_resc
						famsupportindex
							famseeoften_resc famconcern_resc famadvise_resc famhelp_resc
						rel_commanders
							peercomdr relcomm jobcomm repcomm
						patronlvl
							ptrnjob ptrnbiz ptrnfood ptrnschl  ptrnhsing
					ef_score
							ef_arrowtime A_2timesec_resid A_3timesec_resid
							ef_arrowerror  A_2error_resid A_3error_resid
							ef_maze maze3firsttouch_std maze3backtrack_std_resc
							backdigscore_resid";				
					
			gl dvs_e7 "houravg7d nonaghighhouravg7d nonagbizhouravg7d nonagwagehouravg7d
							agriculhouravg7d illicithouravg7d";			
		
		
		# delimit cr;

			qui la var tpassonly "TP Only"
			qui la var cashassonly "Cash Only"
			qui la var tpcashass "TP and Cash"
			
		/* Generate fixed effects dummies */
			qui tab tp_strata_alt, g(tp_dummy)
			qui tab cg_strata, g(cg_dummy)
			qui tab neighborhoodphase, g(nbhd_dummy)
			
			
		* Merge 10k new random assignments for RI *	
		merge m:1 partid using "$UY/data/STYL_sim", nogen

 exit
 
 
/* MAIN TABLES */

*******************
/* Table 1 */
/* Baseline summary statistics and test of balance */
/* Also for Table A1 */
*******************
   	
	local i = 0
	foreach x in  $base {
			local ++i
			local var`i' = "`x'"
			qui sum `x' if round == 1
				local m`i' = r(mean)
				local sd`i' = r(sd)
				local N`i' = r(N)
			
			qui reg `x' tpassigned cashassigned tpcashass I.cg_strata I.tp_strata_alt if round == 1, cluster(strata) 
				local tp_b`i' = _b[tpassigned]
				qui testparm tpassigned
				local tp_p`i' = r(p)
				local ca_b`i' = _b[cashassigned]
				qui testparm cashassigned
				local ca_p`i' = r(p)
				local bo_b`i' = _b[tpcashass]
				qui testparm tpcashass
				local bo_p`i' = r(p)
				qui test tpassigned = cashassigned = tpcashass
				local test_p`i' = r(p)
	}		
		local I `i'
			local ++i
			qui regress tpassigned ${base}  I.tp_strata_alt if round == 1 & (tpassigned | control)
				local tp2_b`=`i'+1' = e(r2)
				qui testparm ${base}
				local tp2_b`=`i'+2' = r(p)
			qui regress cashassigned ${base} I.cg_strata  if round == 1 & (cashassigned | control)
				local ca2_b`=`i'+1' = e(r2)
				qui testparm ${base}
				local ca2_b`=`i'+2' = r(p)
			qui regress tpcashass ${base}  I.cg_strata I.tp_strata_alt if round == 1 & (tpcashass | control)
				local bo2_b`=`i'+1' = e(r2)
				qui testparm ${base}
				local bo2_b`=`i'+2' = r(p)	
	

	local I2 = `i'	
	/* Build Table */
	preserve
		clear
			set obs `i'
			forv i = 1/`I' {
				cap gen var = ""
				qui replace var = "`var`i''" in `i'
				cap gen mean = .
				qui replace mean = `m`i'' in `i'
				cap gen sd = .
				qui replace sd = `sd`i'' in `i'
				cap gen N = .
				qui replace N = `N`i'' in `i'
				
				foreach x in tp ca bo test {
							cap gen `x'_b = .
							cap qui replace `x'_b = ``x'_b`i'' in `i'
							cap gen `x'_p = .
							cap qui replace `x'_p = ``x'_p`i'' in `i'
							
					}
			}

			set obs `=_N+2'
			qui replace var = "R2" in `=_N-1'
			qui replace var = "P-Val" in `=_N'
			foreach x in tp ca bo {
					forv i = `=_N-1'/`=_N' {
						qui replace `x'_b = ``x'2_b`i'' in `i'
					}
				}

			
			export excel using "aer replication.xlsx", sheetreplace sheet("t1 raw") firstrow(var)
	restore
	/* End of table */
	exit
						
/* ITT Tables   */
/* Tables 2, 3, 5, 6, 7 */
/* Appendix tables D7, E1, E8, E9 */
 
	forv i = 1/13 {
		local dvs_t`i' "${dvs_t`i'}"
	}
	local dvs_d7 "$dvs_d7"
	local dvs_e7 "$dvs_e7"
	
	local round_st = "(round == 1)"
	local round_lt = "(round == 5)"
 
 	foreach tab in t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 t13 d7 e7 e9 { 
	local i = 0
	/* Set restrictions for short and long term surveys */
	foreach y in `dvs_`tab'' {
		local ++i
		local var`i' = "`y'"
		/* Loop over short term and long term */
		foreach term in st lt {
			/* Get treatment means mean */
			qui sum `y'_`term'  if unfound_wave == 0 & `round_`term'' & control == 1
				local `term'_controlm`i' = r(mean)
			qui sum `y'_`term'  if unfound_wave == 0 & `round_`term'' & tpassonly == 1
				local `term'_cbtm`i' = r(mean)
			qui sum `y'_`term'  if unfound_wave == 0 & `round_`term'' & cashassonly == 1
				local `term'_cashm`i' = r(mean)
			qui sum `y'_`term'  if unfound_wave == 0 & `round_`term'' & tpcashass == 1
				local `term'_bothm`i' = r(mean)
			if r(N) { 
					/* Run regression */
					qui reg `y'_`term' tpassonly cashassonly tpcashass ${base} ${strata} if `round_`term'' & unfound_wave == 0, r	
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'1`term'_b`i' = _b[`x']
							local `x'1`term'_se`i' = _se[`x']
							local `x'1`term'_n`i'= e(N)
							qui testparm `x'
								local `x'1`term'_p`i' = r(p)
						}
						qui lincom tpcashass - tpassonly
							local tpdif`term'_b`i' = r(estimate)
							local tpdif`term'_se`i' = r(se)
							local tpdif`term'_p`i' = 2*ttail(e(df_r),abs(r(estimate)/r(se)))
						qui lincom tpcashass - cashassonly
							local cashdif`term'_b`i' = r(estimate)
							local cashdif`term'_se`i' = r(se)
							local cashdif`term'_p`i' = 2*ttail(e(df_r),abs(r(estimate)/r(se)))
				/* Format standard errors */
				foreach x in tpassonly1 cashassonly1 tpcashass1 ///
				tpdif cashdif 	  { 
						local se = round(``x'`term'_se`i'',.001)
						/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
						local dec = ""
						local dec = substr("`se'",strpos("`se'","."),.)
						if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
						if (strlen("`dec'")==3) local se = "`se'0"
						if (strlen("`dec'")==2) local se = "`se'00"
						if (strlen("`dec'")<2) local se = "`se'000"
						/* Add asterisks and brackets */
						local `x'`term'_se`i' = "[`se']"
						if (``x'`term'_p`i''<=.10) local `x'`term'_se`i' = "``x'`term'_se`i''*"
						if (``x'`term'_p`i''<=.05) local `x'`term'_se`i' = "``x'`term'_se`i''*"
						if (``x'`term'_p`i''<=.01) local `x'`term'_se`i' = "``x'`term'_se`i''*"
				}
			}
			else {
				local `term'_cm`i' = "."
				foreach x in tpassonly1 cashassonly1 tpcashass1 ///
				tpdif cashdif  {
					local `x'`term'_b`i' = "."
					local `x'`term'_se`i' = ""
				}
			}
		}
	}
	local I = `i'
	preserve
		clear
		qui set obs `=`I'*2'
		forv i = 1/`=_N/2' {
			cap gen var = ""
			qui replace var = "`var`i''st" in `=`i'*2-1'
			qui replace var = "`var`i''lt" in `=`i'*2'
			foreach t in control cbt cash both {
				cap gen `t'mean = .
				qui replace `t'mean = `st_`t'm`i'' in `=`i'*2-1'
				qui replace `t'mean = `lt_`t'm`i'' in `=`i'*2'
			}
			foreach x in tpassonly1 cashassonly1 tpcashass1 ///
			tpdif cashdif  {
				cap gen `x'_b = .
					qui replace `x'_b = ``x'st_b`i'' in `=`i'*2-1'
					qui replace `x'_b = ``x'lt_b`i'' in `=`i'*2'
				cap gen `x'_se = ""
					qui replace `x'_se = "``x'st_se`i''" in `=`i'*2-1'
					qui replace `x'_se = "``x'lt_se`i''" in `=`i'*2'
				cap gen `x'_p = ""
					qui replace `x'_p = "``x'st_p`i''" in `=`i'*2-1'
					qui replace `x'_p = "``x'lt_p`i''" in `=`i'*2'
			}
				cap gen n_total = ""
					qui replace n_total = "`tpassonly1st_n`i''" in `=`i'*2-1'
					qui replace n_total = "`tpassonly1lt_n`i''" in `=`i'*2'
			}
			gen order_1 = -1*mod(_n,2)+1
			gen order_2 = floor(_n/2)
			sort order_1 order_2
				
		export excel using "ITT tables.xlsx", sheetreplace sheet("t`tab' raw") firstrow(var)
	restore
	}
exit
	
*******************
/* Table 4 */
/* Self-reported allocation of the grant, by expenditure category */
*******************

		local i = 0
		foreach x in grant_consump_prcnt_e grant_durassets_prcnt_e grant_drugalc_prcnt_e grant_gifts_prcnt_e grant_bizinvstmnt_prcnt_e grant_savings_prcnt_e grant_healtheduc_prcnt_e {
		local ++i
			local var`i' = "`x'"
			
			qui sum `x' if tpcashtreat==1 
			local both`i'  = r(mean)
			
			qui sum `x' if cashreceived==1
			local cash`i' = r(mean)
			
			qui reg `x' tpcashass ${strata}  ${base}
				local b`i' =_b[tpcashass]
				local n`i' = e(N)
				qui testparm tpcashass
				local p`i' = r(p)
		}
		
		preserve
		clear
		qui set obs 7
		foreach a in var both cash b p n {
			gen `a' = ""
			forv i = 1/7 {
				replace `a' = "``a'`i''" in `i'
				}
			}
		export excel using "aer replication.xlsx", sheetreplace sheet("t4 raw") firstrow(var)
	restore
/* End of table(s) */
$exit



*******************
/* Table 8 */
/* Comparison of Survey and Qualitative validation means at endline */
*******************

/* Set samples */
global sample_all "(control == 1 | tpassigned == 1 | cashassigned == 1)"
global sample_control "(control == 1 )"
global sample_tp "(tpassonly == 1)"
global sample_cash "(cashassonly == 1)"
global sample_both "(tpcashass == 1)"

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
		export excel using "aer replication.xlsx", sheetreplace sheet("t8 raw") firstrow(var)
			
	restore
	exit

	
*******************
/* Table 9 */
/* Estimates of correlation b/w treatment and measurement error */
*******************

la var tpassonly "CBT"
la var cashassonly "Cash"
la var tpcashass "Both"
foreach x in steal marij gambl homeless video phone sensitive nonsensitive {
	/* Set counter */
	local i = 0
	/* Label variables */
	la var sdv_`x' "SDV Measure"
	foreach t in tpassonly cashassonly tpcashass {
		cap qui gen `x'X`t' = sdv_`x'*`t'
	}
	la var `x'Xtpassonly "CBT Interaction"
	la var `x'Xcashassonly "Cash Interaction"
	la var `x'Xtpcashass "Both Interaction"
	

	/* R2's regression -- Block and Round FEs */
	
	local ++i
	local var`i' "R2s Regression, block and round fixed effects"
	local `x'_p`i' = 0
	/* Get DV mean */
	local ++i
	local var`i' "DV mean"
	qui sum `x'_sdv_e if !missing(sdv_`x')
	local `x'_b`i' = r(mean)
	local `x'_p`i' = 0
	
	qui svy: reg `x'_sdv_e sdv_`x' tpassonly cashassonly tpcashass ///
	`x'Xtpassonly `x'Xcashassonly `x'Xtpcashass ${cohorts}
		/* Recover parameters */
		foreach z in _cons sdv_`x' tpassonly cashassonly tpcashass ///
		`x'Xtpassonly `x'Xcashassonly `x'Xtpcashass {
			local ++i
				if "`z'" == "_cons" local var`i' "Constant"
				else local var`i': var la `z'
				local `x'_b`i' = _b[`z']
				local `x'_se`i' = _se[`z']
				qui test `z'
				local `x'_p`i' = r(p)		
		}	
	local ++i
	local var`i' "B0+B1"
	lincom _cons + sdv_`x'
		local `x'_b`i' = r(estimate)
		local `x'_se`i' = r(se)
		local `x'_p`i' = 2*ttail(r(df),r(estimate)/r(se))
	local ++i
	local var`i' "B2+B5"
	lincom tpassonly + `x'Xtpassonly
		local `x'_b`i' = r(estimate)
		local `x'_se`i' = r(se)
		local `x'_p`i' = 2*ttail(r(df),r(estimate)/r(se))
	local ++i
	local var`i' "B3+B6"
	lincom cashassonly + `x'Xcashassonly
		local `x'_b`i' = r(estimate)
		local `x'_se`i' = r(se)
		local `x'_p`i' = 2*ttail(r(df),r(estimate)/r(se))
	local ++i
	local var`i' "B4+B7"
	lincom tpcashass + `x'Xtpcashass
		local `x'_b`i' = r(estimate)
		local `x'_se`i' = r(se)
		local `x'_p`i' = 2*ttail(r(df),r(estimate)/r(se))
	
	
		
	/* Imposing our constraints */
	local ++i
	local var`i' "Imposing our constraints"
	local `x'_p`i' = 0
	/* Get DV mean */
	local ++i
	local var`i' "DV mean"
	qui sum `x'_sdv_e if !missing(sdv_`x')
	local `x'_b`i' = r(mean)
	local `x'_p`i' = 0
		/* Define Constraints */
		constraint 1 `x'Xtpassonly = 0
		constraint 2 `x'Xcashassonly = 0
		constraint 3 `x'Xtpcashass = 0
		constraint 4 sdv_`x' = 1
	qui svy: cnsreg `x'_sdv_e sdv_`x' tpassonly cashassonly tpcashass ///
	`x'Xtpassonly `x'Xcashassonly `x'Xtpcashass  ${cohorts}, c(1-4)
		/* Recover parameters */
		local us_`x'_n = e(N)
		foreach z in _cons sdv_`x' tpassonly cashassonly tpcashass ///
		`x'Xtpassonly `x'Xcashassonly `x'Xtpcashass {
			local ++i
				if "`z'" == "_cons" local var`i' "Constant"
				else local var`i': var la `z'
				local `x'_b`i' = _b[`z']
				local `x'_se`i' = _se[`z']
				qui test `z'
				local `x'_p`i' = r(p)	
		}
		
	** New R2 constraints
	local ++i
	local var`i' "New R2s Regression"
	local `x'_p`i' = 0
	/* Get DV mean */
	local ++i
	local var`i' "DV mean"
	qui sum `x'_sdv_e if !missing(sdv_`x')
	local `x'_b`i' = r(mean)
	local `x'_p`i' = 0
	
	qui svy: reg `x'_sdv_e sdv_`x' ${cohorts}
		/* Recover parameters */
		foreach z in _cons sdv_`x' {
			local ++i
				if "`z'" == "_cons" local var`i' "Constant"
				else local var`i': var la `z'
				local `x'_b`i' = _b[`z']
				local `x'_se`i' = _se[`z']
				qui test `z'
				local `x'_p`i' = r(p)		
		}	
	
	
	local I = `i'
	
	/* Format standard errors */
	forv i = 1/`I' { 
			local se = round(``x'_se`i'',.001)
			/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
			local dec = ""
			local dec = substr("`se'",strpos("`se'","."),.)
			if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
			if (strlen("`dec'")==3) local se = "`se'0"
			if (strlen("`dec'")==2) local se = "`se'00"
			if (strlen("`dec'")<2) local se = "`se'000"
			/* Add asterisks and brackets */
			local `x'`term'_se`i' = "[`se']"
			if (``x'_p`i''<=.10) local `x'_se`i' = "``x'_se`i''*"
			if (``x'_p`i''<=.05) local `x'_se`i' = "``x'_se`i''*"
			if (``x'_p`i''<=.01) local `x'_se`i' = "``x'_se`i''*"
	}
	drop `x'X*
}
preserve
	clear
	set obs `=`I'*2'
	gen var = ""
	forv i = 1/`I' {
		qui replace var = "`var`i''" in `=2*`i'-1'
	}
	foreach x in steal marij gambl homeless video phone sensitive nonsensitive {
		qui gen `x' = ""
		forv i = 1/`I' {
			qui replace `x' = "``x'_b`i''" in `=2*`i'-1'
			qui replace `x' = "``x'_se`i''" in `=2*`i''
		}
	}
	drop if steal == "[0000]***"
	export excel using "aer replication.xlsx", sheetreplace sheet("t9 raw") firstrow(var)
restore



*********************
/* APPENDIX TABLES */
*********************

******************
/* Table A2 */
/* Baseline summary statistics and test of balance for those found at endline */
/* We use round == 5 to match up sample size from ATE tables */
******************
	local i = 0
	foreach x in  $base {
			local ++i
			local var`i' = "`x'"
			qui sum `x' if round == 5 & unfound == 0 
				local m`i' = r(mean)
				local sd`i' = r(sd)
				local N`i' = r(N)
			
			qui reg `x' tpassigned cashassigned tpcashass I.cg_strata I.tp_strata_alt if round == 5 & unfound == 0, cluster(strata)
				local tp_b`i' = _b[tpassigned]
				qui testparm tpassigned
				local tp_p`i' = r(p)
				local ca_b`i' = _b[cashassigned]
				qui testparm cashassigned
				local ca_p`i' = r(p)
				local bo_b`i' = _b[tpcashass]
				qui testparm tpcashass
				local bo_p`i' = r(p)
				qui test tpassigned = cashassigned = tpcashass
				local test_p`i' = r(p)
	}		
			qui regress tpassigned ${base} I.tp_strata_alt if round == 5 & unfound == 0 & (tpassigned | control )
				local tp2_b`=`i'+1' = e(r2)
				qui testparm ${base}
				local tp2_b`=`i'+2' = r(p)
			qui regress cashassigned ${base} I.cg_strata if round == 5 & unfound == 0 & (cashassigned | control )
				local ca2_b`=`i'+1' = e(r2)
				qui testparm ${base}
				local ca2_b`=`i'+2' = r(p)
			qui regress tpcashass ${base} I.cg_strata I.tp_strata_alt if round == 5 & unfound == 0 & (tpcashass | control )
				local bo2_b`=`i'+1' = e(r2)
				qui testparm ${base}
				local bo2_b`=`i'+2' = r(p)	
	

	local I = `i'	
	/* Build Table */
	preserve
		clear
			set obs `i'
			forv i = 1/`I' {
				cap gen var = ""
				qui replace var = "`var`i''" in `i'
				cap gen mean = .
				qui replace mean = `m`i'' in `i'
				cap gen sd = .
				qui replace sd = `sd`i'' in `i'
				cap gen N = .
				qui replace N = `N`i'' in `i'
				
				foreach x in tp ca bo test {
							cap gen `x'_b = .
							cap qui replace `x'_b = ``x'_b`i'' in `i'
							cap gen `x'_p = .
							cap qui replace `x'_p = ``x'_p`i'' in `i'
							
					}
			}  

			set obs `=_N+2'
			qui replace var = "R2" in `=_N-1'
			qui replace var = "P-Val" in `=_N'
			foreach x in tp ca bo {
					forv i = `=_N-1'/`=_N' {
				 		qui replace `x'_b = ``x'2_b`i'' in `i'
					}
				}

			
			export excel using "aer replication.xlsx", sheetreplace sheet("ta2 raw") firstrow(var)
	restore
	/* End of table */
	exit


*******************
/* Table A4  */ 
/* Survey response rates by wave and treatment status */
*******************
cap drop ALL all 
cap drop treat_temp
gen ALL = (STEL | LTEL)
gen all = 1
foreach w in STEL LTEL ALL {
	foreach t in control tpassonly cashassonly tpcashass all {
		count if `w' & `t'
			local N = r(N)
		count if `w' & `t' & unfound == 0
			local n = r(N)
			local `t'`w'f = r(N)
		local `t'`w'rate = `n'/`N'
		count if `w' & `t' & unfound
			local `t'`w'u = r(N)

	}
	foreach t in tpassonly cashassonly tpcashass {
		gen treat_temp = 0 if control
		replace treat_temp = 1 if `t'
		reg unfound treat_temp if `w', cluster(partid)
		qui testparm treat_temp
		local `t'`w'pval =r(p)
		drop treat_temp
	}
}
foreach t in control tpassonly cashassonly tpcashass all {
	count if `t' == 1
		local N = r(N)
	count if `t' == 1 & unfound == 0
		local n = r(N)
	local `t'7rate = `n'/`N'
}
preserve
	clear
	qui set obs 16
	qui gen WAVE = ""
	foreach t in control tpassonly cashassonly tpcashass all {
		qui gen `t' = .
		local i = 0
		foreach w in STEL LTEL ALL {
			local ++i
			qui replace WAVE = "`w'" in `i'
			cap replace `t' = ``t'`w'u' in `i'
			local ++i
			cap replace `t' = ``t'`w'f' in `i'
			local ++i
			qui replace `t' = ``t'`w'rate' in `i'
			local ++i
			cap replace `t' = ``t'`w'pval' in `i'
		}
	}
	order WAVE control tpassonly cashassonly tpcashass
	export excel using "aer replication.xlsx", sheetreplace sheet("ta4 raw") firstrow(var)
restore
	exit 

*******************
/* Table A5  */ 
/* Attrition and compliance */
*******************

gl base_small "age_b livepartner_b hhunder15_b school_b cogabilities_z_b health_resc_b mentalhealth_z_b warexper_b success_b savstockp99_b illicit7da_zero_b total7da_zero_b badbehavior_index_b personalitystd_b patient_game_real_b"

			* Attrition Analysis
				local i = 0
				sum unfound if round==1 
				local mean_1 = r(mean)
				local n_1 = r(N)
				qui svy: reg  unfound tpassonly cashassonly tpcashass $base_small $strata
					foreach x in tpassonly cashassonly tpcashass $base_small  {
					local ++i
							local x_`i' = "`x'"
							local b1_`i' = _b[`x']
							local se1_`i' = _se[`x']
							qui testparm `x'
								local p1_`i' = r(p)
					}
					local r2_1 = e(r2)	
					qui testparm $base_small
					local pstat_1 = r(p)
	

					
			* Compliance Analysis
				local i = 2
					* Cash Compliance
					sum cashreceived if cashassigned==1 & round == 1
					local mean_2 = r(mean)
					local n_2 = r(N)
					qui svy: reg  cashreceived  tpcashass $base_small $strata if cashassigned==1
					foreach x in tpcashass $base_small {
						local ++i 
							local b2_`i' = _b[`x']
							local se2_`i' = _se[`x']
							qui testparm `x'
								local p2_`i' = r(p)
					}
					local r2_2 = e(r2)	
					qui testparm $base_small
					local pstat_2 = r(p)
					
					
				* Therapy w cash, Completed at least 9 sessions
					local i = 2
					sum tptreatment if tpassigned==1 & round == 1
					local mean_3 = r(mean)
					local n_3 = r(N)
					qui svy: reg  tptreatment tpcashass $base_small $strata if tpassigned==1
					foreach x in tpcashass $base_small  {
						local ++i
							local b3_`i' = _b[`x']
							local se3_`i' = _se[`x']
							qui testparm `x'
								local p3_`i' = r(p)
					}
					local r2_3 = e(r2)
					qui testparm $base_small
					local pstat_3 = r(p)
						
					* Therapy, Completed at least 80% of sessions
					sum attend_80 if tpassigned==1 & round == 1
					local mean_4 = r(mean)
					local n_4 = r(N)
					local i = 2
					qui svy: reg  attend_80 tpcashass $base_small $strata if tpassigned==1
					foreach x in tpcashass $base_small {
						local ++i
							cap { 
							local b4_`i' = _b[`x']
							local se4_`i' = _se[`x']
							qui testparm `x'
								local p4_`i' = r(p)
								}
					}
					local r2_4 = e(r2)	
					qui testparm $base_small
					local pstat_4 = r(p)
			
			local v = `i'
				
				/* Format standard errors */
				forv x = 1/4  { 
					forv i = 1/`v' { 
						local se = round(`se`x'_`i'',.001)
						/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
						local dec = ""
						local dec = substr("`se'",strpos("`se'","."),.)
						if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
						if (strlen("`dec'")==3) local se = "`se'0"
						if (strlen("`dec'")==2) local se = "`se'00"
						if (strlen("`dec'")<2) local se = "`se'000"
						/* Add asterisks and brackets */
						local se`x'_`i' = "[`se']"
						cap {
							if (`p`x'_`i''<=.10) local se`x'_`i' = "`se`x'_`i''*"
							if (`p`x'_`i''<=.05) local se`x'_`i' = "`se`x'_`i''*"
							if (`p`x'_`i''<=.01) local se`x'_`i' = "`se`x'_`i''*"
					}
				}
			} 
			
	preserve
		local I = `v'
		clear
		qui set obs `=`I'+4' 
		
		gen x = ""
		forv i = 1/`v' {
			replace x = "`x_`i''" in `i'
		}
		
		forv y = 1/4 {
			foreach x in b se {
				qui gen `x'`y' = ""
				forv i = 1/`v' {
						replace `x'`y' = "``x'`y'_`i''" in `i'

				}
			}
			replace b`y' = "`n_`y''" in `=`I'+1'
			replace b`y' = "`mean_`y''" in `=`I'+2'
			replace b`y' = "`r2_`y''" in `=`I'+3'
			replace b`y' = "`pstat_`y''" in `=`I'+4'
		}
		
	export excel using "aer replication.xlsx", sheetreplace sheet("ta5 raw") firstrow(var)
	restore	 
	exit
	
	**********************								
	/* Appendix ATE Tables */
	/* D1, D2, D3, D4, D5 */
	/* Long run only */
	**********************
	forv i = 1/5 {
		local dvs_d`i' "${dvs_d`i'}"
	}

	local round_lt = "round == 5"

	foreach tab in d1 d2 d3 d4 d5 {  
	local i = 0
	/* Set restrictions for short and long term surveys */
	foreach y in `dvs_`tab'' {
		local ++i
		local var`i' = "`y'"
		/* Loop over short term and long term */
		local term lt 
			/* Get treatment means mean */
			qui sum `y'_`term'  if unfound_wave == 0 & `round_`term'' & control == 1
				local `term'_controlm`i' = r(mean)
			qui sum `y'_`term'  if unfound_wave == 0 & `round_`term'' & tpassonly == 1
				local `term'_cbtm`i' = r(mean)
			qui sum `y'_`term'  if unfound_wave == 0 & `round_`term'' & cashassonly == 1
				local `term'_cashm`i' = r(mean)
			qui sum `y'_`term'  if unfound_wave == 0 & `round_`term'' & tpcashass == 1
				local `term'_bothm`i' = r(mean)
			if r(N) {
					/* Run first regression */
					qui reg `y'_`term' tpassonly cashassonly tpcashass ${base} ${strata} if `round_`term'' & unfound_wave == 0, r	
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'1`term'_b`i' = _b[`x']
							local `x'1`term'_se`i' = _se[`x']
							local `x'1`term'_n`i'= e(N)
							qui testparm `x'
								local `x'1`term'_p`i' = r(p)
						}
						qui lincom tpcashass - tpassonly
							local tpdif`term'_b`i' = r(estimate)
							local tpdif`term'_se`i' = r(se)
							local tpdif`term'_p`i' = 2*ttail(e(df_r),abs(r(estimate)/r(se)))
						qui lincom tpcashass - cashassonly
							local cashdif`term'_b`i' = r(estimate)
							local cashdif`term'_se`i' = r(se)
							local cashdif`term'_p`i' = 2*ttail(e(df_r),abs(r(estimate)/r(se)))
	
				/* Format standard errors */
				foreach x in tpassonly1 cashassonly1 tpcashass1 ///
				tpdif cashdif  { 
						local se = round(``x'`term'_se`i'',.001)
						/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
						local dec = ""
						local dec = substr("`se'",strpos("`se'","."),.)
						if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
						if (strlen("`dec'")==3) local se = "`se'0"
						if (strlen("`dec'")==2) local se = "`se'00"
						if (strlen("`dec'")<2) local se = "`se'000"
						/* Add asterisks and brackets */
						local `x'`term'_se`i' = "[`se']"
						if (``x'`term'_p`i''<=.10) local `x'`term'_se`i' = "``x'`term'_se`i''*"
						if (``x'`term'_p`i''<=.05) local `x'`term'_se`i' = "``x'`term'_se`i''*"
						if (``x'`term'_p`i''<=.01) local `x'`term'_se`i' = "``x'`term'_se`i''*"
				}
			}
			else {
				local `term'_cm`i' = "."
				foreach x in tpassonly1 cashassonly1 tpcashass1 ///
				tpdif cashdif  { /* tpassigned3 cashassigned3 */
					local `x'`term'_b`i' = "."
					local `x'`term'_se`i' = ""
				}
			}
		}
	
	local I = `i'
	preserve
		clear
		qui set obs `I'
		forv i = 1/`I' {
			cap gen var = ""
			qui replace var = "`var`i''lt" in `i'
			foreach t in control cbt cash both {
				cap gen `t'mean = .
				qui replace `t'mean = `lt_`t'm`i'' in `i'
			}
			foreach x in tpassonly1 cashassonly1 tpcashass1 ///
			tpdif cashdif {
				cap gen `x'_b = .
					qui replace `x'_b = ``x'lt_b`i'' in `i'
				cap gen `x'_se = ""
					qui replace `x'_se = "``x'lt_se`i''" in `i'
			}
				cap gen n_total = ""
					qui replace n_total = "`tpassonly1lt_n`i''" in `i'
			}
		export excel using "aer replication.xlsx", sheetreplace sheet("t`tab' raw") firstrow(var)
	restore
	}
exit
	
	
*******************
/* Table E.2 */
/* Robustness to alternative index construction and outcome measurement */
*******************

	local pooledr_st = "(round == 1 | round == 2)"
	local pooledr_lt = "(round == 5 | round == 6)"
	local round_st = 1
	local round_lt = 5
	local i = 0
	local j = 0 /* for RI, to be incremented */
	/* Set restrictions for short and long term surveys */
	foreach y in fam_econ fam_asb mech_allexceptef  {
		local ++i
		local var`i' = "`y'"
		/* Loop over short term and long term */
		foreach term in st lt {	
					/* 1. Average, no cluster */
					cap {
						qui reg `y'_`term' tpassonly cashassonly tpcashass ${base} ${strata} if round == `round_`term'' & unfound_wave == 0, r
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'1`term'_b`i' = _b[`x']
							local `x'1`term'_se`i' = _se[`x']
							local `x'1`term'_n`i' = e(N)
							qui testparm `x'
								local `x'1`term'_p`i' = r(p)
						}
					}
					
					/* 4. Randomization Inference for averages */
						qui reg `y'_`term' tpassonly cashassonly tpcashass ${base} ${strata} if round == `round_`term'' & unfound_wave == 0, r
						/* Recover Coefficients */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'2`term'_b`i' = _b[`x']
						}
					
						/* For RI SE, create version of outcome variables w/out ATEs */
						qui gen `y'_sim_`term' = `y'_`term'
						foreach x in tpassonly cashassonly tpcashass {
							replace `y'_sim_`term' = `y'_sim_`term' - ``x'2`term'_b`i'' if `x'
						}
						
						forv k = 1/1000 {
							set seed `=`j'*10000*`k''
							qui gen tpassonly_sim`k' = 0 
							qui gen cashassonly_sim`k' = 0
							qui gen tpcashass_sim`k' = 0
							replace tpassonly_sim`k'=1 if t`k'==1
							replace cashassonly_sim`k'=1 if t`k'==2
							replace tpcashass_sim`k'=1 if t`k'==3
							
							* for point estimates *
							qui reg `y'_`term' tpassonly_sim`k' cashassonly_sim`k' tpcashass_sim`k' ${base} `dummy_`unit'' if round == `round_`term'' & unfound_wave == 0
							foreach x in tpassonly cashassonly tpcashass {
								local b_`x'_`k' = _b[`x'_sim`k']
							}
							* for standard errors
							qui gen `y'_`term'_`k' = `y'_sim_`term'
							foreach x in tpassonly cashassonly tpcashass {
								* create new outcome variables assuming constant treatment effects
								qui replace `y'_`term'_`k' = `y'_`term'_`k' + ``x'2`term'_b`i'' if `x'_sim`k'==1
							}
							qui reg `y'_`term'_`k' tpassonly_sim`k' cashassonly_sim`k' tpcashass_sim`k' ${base} `dummy_`unit'' if round == `round_`term'' & unfound_wave == 0
							foreach x in tpassonly cashassonly tpcashass {
								local bse_`x'_`k' = _b[`x'_sim`k']
							}
							drop tpassonly_sim`k' cashassonly_sim`k' tpcashass_sim`k' `y'_`term'_`k' 
						}
						drop `y'_sim_`term'
						preserve
							clear
							set obs 1000
							foreach x in tpassonly cashassonly tpcashass {
								qui gen `x' = .
								qui gen `x'_se = . 
								qui gen fail = 0
								forv k = 1/1000 {
									qui replace `x' =  `b_`x'_`k'' in `k'
									qui replace fail = 1 in `k' if abs(``x'2`term'_b`i'') <= abs(`b_`x'_`k'') 
									qui replace `x'_se = `bse_`x'_`k'' in `k'
									}
								qui sum `x'_se
									local `x'2`term'_se`i' = r(sd)
								egen pval = mean(fail)
								local `x'2`term'_p`i' = round(pval,.001)
								drop fail pval
								}
						restore   
					
					/** 3. Average of main components, pooled **/
					cap {
						svy: reg  `y'_e  tpassonly cashassonly tpcashass ${strata}  ${base} if `pooledr_`term'' & unfound==0
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'3`term'_b`i' = _b[`x']
							local `x'3`term'_se`i' = _se[`x']
							local `x'3`term'_n`i' = e(N)
							qui testparm `x'
								local `x'3`term'_p`i' = r(p)
						}
					}
						
					/* 4. Pooled with all survey questions */
					cap {
						svy: reg  `y'_ew_z_e  tpassonly cashassonly tpcashass ${strata}  ${base} if `pooledr_`term'' & unfound==0
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'4`term'_b`i' = _b[`x']
							local `x'4`term'_se`i' = _se[`x']
							local `x'4`term'_n`i' = e(N)
							qui testparm `x'
								local `x'4`term'_p`i' = r(p)
						}
					}	
						
				/* 5. Covariance Weighted, Average */
					cap {
						reg `y'_cov_`term' tpassonly cashassonly tpcashass ${base} ${strata} if round == `round_`term'' & unfound_wave == 0, r
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'5`term'_b`i' = _b[`x']
							local `x'5`term'_se`i' = _se[`x']
							local `x'5`term'_n`i' = e(N)
							qui testparm `x'
								local `x'5`term'_p`i' = r(p)
						}
					}
					
				/* 5. Covariance Weighted, Average, remove domestic violence */
					cap {
						reg `y'_cov2_`term' tpassonly cashassonly tpcashass ${base} ${strata} if round == `round_`term'' & unfound_wave == 0, r
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'6`term'_b`i' = _b[`x']
							local `x'6`term'_se`i' = _se[`x']
							local `x'6`term'_n`i' = e(N)
							qui testparm `x'
								local `x'6`term'_p`i' = r(p)
						}
					}	
			
				
				/* Format standard errors */
				foreach z in 1 2 3 4 5 6  {
					foreach x in tpassonly`z' cashassonly`z' tpcashass`z' {
							local se = round(``x'`term'_se`i'',.001)
							/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
							local dec = ""
							local dec = substr("`se'",strpos("`se'","."),.)
							if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
							if (strlen("`dec'")==3) local se = "`se'0"
							if (strlen("`dec'")==2) local se = "`se'00"
							if (strlen("`dec'")<2) local se = "`se'000"
							/* Add asterisks and brackets */
							local `x'`term'_se`i' = "[`se']"
							cap if (``x'`term'_p`i''<=.10) local `x'`term'_se`i' = "``x'`term'_se`i''*"
							cap if (``x'`term'_p`i''<=.05) local `x'`term'_se`i' = "``x'`term'_se`i''*"
							cap if (``x'`term'_p`i''<=.01) local `x'`term'_se`i' = "``x'`term'_se`i''*"
					}
				}
			}
		}
	local I = `i'
	preserve
		clear
		qui set obs `=`I'*4'
		forv i = 1/`I' {
			cap gen var = ""
			qui replace var = "`var`i''st" in `=`i'*4-3'
			qui replace var = "`var`i''lt" in `=`i'*4-1'
			forv z = 1/6 {
				foreach x in tpassonly cashassonly tpcashass {
					cap gen `x'`z' = ""
						qui replace `x'`z' = "``x'`z'st_b`i''" in `=`i'*4-3'
						qui replace `x'`z' = "``x'`z'st_se`i''" in `=`i'*4-2'
						qui replace `x'`z' = "``x'`z'lt_b`i''" in `=`i'*4-1'
						qui replace `x'`z' = "``x'`z'lt_se`i''" in `=`i'*4'
						
						}
			}
		}
		export excel using "aer replication.xlsx", sheetreplace sheet("te1 raw") firstrow(var)
	restore


*******************
/* Table E.3 */
/* Robustness to alternative attrition scenarios */
*******************
	local pooledr_st = "(round == 1 | round == 2)"
	local pooledr_lt = "(round == 5 | round == 6)"
	local round_st = "round==1"
	local round_lt = "round==5"
	local i = 0
	/* Set restrictions for short and long term surveys */
	foreach y in fam_econ fam_asb mech_allexceptef  {
		local ++i
		local var`i' = "`y'"
		/* Loop over short term and long term */
		foreach term in st lt {	
					/** Regular Averages of Indices **/
					/* Main Specification */
					cap {
						qui reg  `y'_`term' tpassonly cashassonly tpcashass ${strata}  ${base}  if `round_`term'',r 
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'1`term'_b`i' = _b[`x']
							local `x'1`term'_se`i' = _se[`x']
							local `x'1`term'_n`i' = e(N)
							qui testparm `x'
								local `x'1`term'_p`i' = r(p)
						}
					}
					/* Attrition .9/.1 */
					cap {
						qui reg  `y'_`term'9010  tpassonly cashassonly tpcashass ${strata}  ${base} if `round_`term'' , r
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'2`term'_b`i' = _b[`x']
							local `x'2`term'_se`i' = _se[`x']
							local `x'2`term'_n`i' = e(N)
							qui testparm `x'
								local `x'2`term'_p`i' = r(p)
						}
					}

					/* Attrition .75/.25 */
					cap {
						qui reg  `y'_`term'7525  tpassonly cashassonly tpcashass ${strata}  ${base}  if `round_`term'' , r
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'3`term'_b`i' = _b[`x']
							local `x'3`term'_se`i' = _se[`x']
							local `x'3`term'_n`i' = e(N)
							qui testparm `x'
								local `x'3`term'_p`i' = r(p)
						}
					}
					
					/* Attrition 0/1 */
					cap {
						qui reg  `y'_`term'1000  tpassonly cashassonly tpcashass ${strata}  ${base} if `round_`term'' , r
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'4`term'_b`i' = _b[`x']
							local `x'4`term'_se`i' = _se[`x']
							local `x'4`term'_n`i' = e(N)
							qui testparm `x'
								local `x'4`term'_p`i' = r(p)
						}
					}

					/* Attrition, Manski */
					cap {
						qui reg  `y'_`term'maxmin  tpassonly cashassonly tpcashass ${strata}  ${base} if `round_`term'' ,r 
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'5`term'_b`i' = _b[`x']
							local `x'5`term'_se`i' = _se[`x']
							local `x'5`term'_n`i' = e(N)
							qui testparm `x'
								local `x'5`term'_p`i' = r(p)
						}
					}

				/* Format standard errors */
				forv z = 1/5 {
					foreach x in tpassonly`z' cashassonly`z' tpcashass`z' {
							local se = round(``x'`term'_se`i'',.001)
							/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
							local dec = ""
							local dec = substr("`se'",strpos("`se'","."),.)
							if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
							if (strlen("`dec'")==3) local se = "`se'0"
							if (strlen("`dec'")==2) local se = "`se'00"
							if (strlen("`dec'")<2) local se = "`se'000"
							/* Add asterisks and brackets */
							local `x'`term'_se`i' = "[`se']"
							cap if (``x'`term'_p`i''<=.10) local `x'`term'_se`i' = "``x'`term'_se`i''*"
							cap if (``x'`term'_p`i''<=.05) local `x'`term'_se`i' = "``x'`term'_se`i''*"
							cap if (``x'`term'_p`i''<=.01) local `x'`term'_se`i' = "``x'`term'_se`i''*"
					}
				}
			}
		}
	local I = `i'
	preserve
		clear
		qui set obs `=`I'*6'
		forv i = 1/`I' {
			cap gen var = ""
			qui replace var = "`var`i''st" in `=`i'*6-5'
			qui replace var = "`var`i''lt" in `=`i'*6-3'
			forv z = 1/5 {
				foreach x in tpassonly cashassonly tpcashass {
					cap gen `x'`z' = ""
						qui replace `x'`z' = "``x'`z'st_b`i''" in `=`i'*6-5'
						qui replace `x'`z' = "``x'`z'st_se`i''" in `=`i'*6-4'
						qui replace `x'`z' = "``x'`z'lt_b`i''" in `=`i'*6-3'
						qui replace `x'`z' = "``x'`z'lt_se`i''" in `=`i'*6-2'
						qui replace `x'`z' = "``x'`z'lt_n`i''" in `=`i'*6-1'
						qui replace `x'`z' = "``x'`z'lt_n`i''" in `=`i'*6'
				}
			}
		}
		export excel using "aer replication.xlsx", sheetreplace sheet("te2 raw") firstrow(var)
	restore
/* End of table(s) */
exit

*******************
/* Table E.4 */
/* Program impacts on therapy/cash only vs both */
*******************

	local round_st = "(round == 1)"
	local round_lt = "(round == 5)"		
	local i = 0
	
	foreach y in fam_econ fam_asb mech_allexceptef {
		local ++i
		/* Loop over short term and long term */
		foreach term in st lt {
		local var`i' = "`term'"
			/* Get treatment means mean */
					/* Run first regression */
					qui cap reg  `y'_`term'  tpassonly cashassonly tpcashass ${strata}  ${base} if `round_`term''  & unfound_wave==0, r
						/* Recover Coefficients, standard errors, and p-values */

					local diff_t_`term'_`i' = _b[tpcashass] -  _b[tpassonly]
					local diff_c_`term'_`i' = _b[tpcashass] -  _b[cashassonly]
					qui test tpassonly  =  tpcashass
					local test_t_`term'_`i' = r(p)	
					qui test cashassonly = tpcashass
					local test_c_`term'_`i' = r(p)
					local n_`i' = e(N)
					
				}
			}
			
	local I = `i'
	preserve
			clear
			set obs 5
			gen var = "" 
			forv z = 1/4 {
						qui replace var = "therapy - st" in 1
						qui replace var = "therapy - lt" in 2
						qui replace var = "cash - st" in 3
						qui replace var = "cash - lt" in 4
						qui replace var = "n" in 5
				}
			forv i = 1/5 {
					foreach q in diff test {
						gen _`i'_`q' = ""
						qui replace _`i'_`q' = "``q'_t_st_`i''" in 1
						qui replace _`i'_`q' = "``q'_t_lt_`i''" in 2	
						qui replace _`i'_`q' = "``q'_c_st_`i''" in 3
						qui replace _`i'_`q' = "``q'_c_lt_`i''" in 4
						cap replace _`i'_`q' = "`n_`i''" in 5
					}
				}
			
	
		export excel using "aer replication.xlsx", sheetreplace sheet("te4 raw") firstrow(var)
	restore
	exit
	
*******************
/* Table E5 */
/* Testing the difference between short- and long-term impacts of each treatment arm */
*******************

gen stel = (round == 1) | (round == 2)
gen ltel = (round == 5) | (round == 6)

foreach q in stel ltel {
	foreach x in tpassonly cashassonly tpcashass {
		gen `x'X`q' = `x' * `q'
	}
}
/* Pool, clustered */
		local j = 0
		local z = 0
		foreach y in fam_econ fam_asb mech_allexceptef {
		local ++j
		local var`j' = "`y'"
		reg `y'_e stel tpassonly cashassonly tpcashass tpassonlyXstel cashassonlyXstel tpcashassXstel ${base} ${strata} if unfound_wave == 0, cluster(partid) robust
				/* Recover Coefficients, standard errors, and p-values */
					local i = 0
					foreach x in stel tpassonly cashassonly tpcashass tpassonlyXstel cashassonlyXstel tpcashassXstel {								
						local ++z
						local ++i
						local var_`z' = "`x'" 
						local `y'_b_`i' = _b[`x']
						local `y'_se_`i' = _se[`x']
						local `y'_p_`i' = 2*ttail(e(df_r),abs(_b[`x']/_se[`x']))
						local `y'_n_`i' = e(N)
											
				/* Format Standard Errors */ 
						local se_`i' = ``y'_se_`i''
						local p_`i' = ``y'_p_`i''
						local se_`i' = round(`se_`i'',.001)
						/* Occasionally the round function gives output 
						like 1.2340000000000001. Here, we truncate those outputs */
							local dec = ""
							local dec = substr("`se_`i''",strpos("`se_`i''","."),.)
							if (strlen("`dec'")>4) local se_`i' = substr("`se_`i''",1,strpos("`se_`i''",".")+3)
							if (strlen("`dec'")==3) local se_`i' = "`se_`i''0"
							if (strlen("`dec'")==2) local se_`i' = "`se_`i''00"
							if (strlen("`dec'")<2) local se_`i' = "`se_`i'000"
						/* Put some brackets and asterisks on the standard errors */
							local se_`i' = "[`se_`i'']"
							if (`p_`i''<=.1) local se_`i' = "`se_`i''*"
							if (`p_`i''<=.05) local se_`i' = "`se_`i''*"
							if (`p_`i''<=.01) local se_`i' = "`se_`i''*"
						local `y'_se_`i' = "`se_`i''"	
					}
				}

		preserve
			clear
			set obs 7
			gen var = "" 
			forv z = 1/7 {
						qui replace var = "`var_`z''" in `z' 
				}
			foreach y in fam_econ fam_asb mech_allexceptef {
					foreach q in b se n {
						gen `y'_`q' = ""
						forv i = 1/7 {
						qui replace `y'_`q' = "``y'_`q'_`i''" in `i'
							}
					}
				}
		
		export excel using "aer replication.xlsx", sheetreplace sheet("te5 raw") firstrow(var)
				
	restore					
	exit

	
*******************
/* Table E.6 */
/* Impacts on crime incidence */
*******************

	local i = 0
	/* Set restrictions for short and long term surveys */
	foreach y in crimes2wx drugsell2wx stealnb stealtakethingsx stealmistakecorrx ///
	stealscrapex stealpickpocketx stealscamx stealblackdeedx stealmuggerx stealarmedrobx arrested {
		local ++i
		local var`i' = "`y'"
			/* Get treatment means mean */
			qui sum `y'_lt  if unfound == 0 & (round == 5) & control == 1
				local controlm`i' = r(mean)
			/* Run first regression */
			qui cap reg  `y'_lt  tpassonly cashassonly tpcashass ${strata}  ${base} if round == 5  & unfound_wave==0,r
				/* Recover Coefficients, standard errors, and p-values */
				foreach x in tpassonly cashassonly tpcashass {
					local tpcashass_b`i' = _b[`x']
					local tpcashass_se`i' = _se[`x']
			 		qui testparm `x'
						local tpcashass_p`i' = r(p)
				}	

			/* Format standard errors */
			foreach x in tpcashass { 
					local se = round(``x'_se`i'',.001)
					/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
					local dec = ""
					local dec = substr("`se'",strpos("`se'","."),.)
					if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
					if (strlen("`dec'")==3) local se = "`se'0"
					if (strlen("`dec'")==2) local se = "`se'00"
					if (strlen("`dec'")<2) local se = "`se'000"
					/* Add asterisks and brackets */
					local `x'_se`i' = "[`se']"
					if (``x'_p`i''<=.10) local `x'_se`i' = "``x'_se`i''*"
					if (``x'_p`i''<=.05) local `x'_se`i' = "``x'_se`i''*"
					if (``x'_p`i''<=.01) local `x'_se`i' = "``x'_se`i''*"
		}
	}
	local I = `i'
	preserve
		clear
		qui set obs `I'
		forv i = 1/`I' {
			cap gen var = ""
			qui replace var = "`var`i''" in `i'
			cap gen controlmean = .
			qui replace controlmean = `controlm`i'' in `i'
				cap gen tpcashass_b = .
					qui replace tpcashass_b = `tpcashass_b`i'' in `i'
				cap gen tpcashass_se = ""
					qui replace tpcashass_se = "`tpcashass_se`i''" in `i'
		}
		destring controlmean tpcashass_b, replace
		gen pct = tpcashass_b/controlmean
		gen annmean = controlmean * 26
		gen annimpact = tpcashass_b * 26
		export excel using "aer replication.xlsx", sheetreplace sheet("te6 raw") firstrow(var)
	restore

/* End of table(s) */

exit

*******************
/* Table E.7 */
/* Impact heterogeneity */
*******************

	local hetvar_asb1 = "badbehavior_index_b_noimp"
	local hetvar_asb2 = "sctp_b_noimp"
	
	local round_st = "(round == 1)"
	local round_lt = "(round == 5)"

	foreach tab in asb1   {
	local i = 0
	/* Set restrictions for short and long term surveys */
	foreach y in badbehavior_index  { 
		local ++i
		local var`i' = "`y'"
		/* Loop over short term and long term */
		foreach term in st lt {
				/* Run 3nd regression */
				cap noi reg  `y'_`term' tpassonly cashassonly tpcashass ///
						tpassonly##c.`hetvar_`tab'' cashassonly##c.`hetvar_`tab'' tpcashass##c.`hetvar_`tab'' ///
						`hetvar_`tab'' ${strata}  ${base} if `round_`term''  & unfound==0, r
				if !_rc {	
					/* Recover Coefficients, standard errors, and p-values */
					local k = 0
					foreach x in "tpassonly" "cashassonly" "tpcashass" ///
					"1.tpassonly#c.`hetvar_`tab''" "1.cashassonly#c.`hetvar_`tab''" "1.tpcashass#c.`hetvar_`tab''" {
						local ++k
						local `k'`term'_b`i' = _b[`x']
						local `k'`term'_se`i' = _se[`x']
						qui testparm `x'
							local `k'`term'_p`i' = r(p)
					}
					/* Format standard errors */
					forv x =1/6 {
							local se = round(``x'`term'_se`i'',.001)
							/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
							local dec = ""
							local dec = substr("`se'",strpos("`se'","."),.)
							if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
							if (strlen("`dec'")==3) local se = "`se'0"
							if (strlen("`dec'")==2) local se = "`se'00"
							if (strlen("`dec'")<2) local se = "`se'000"
							/* Add asterisks and brackets */
							local `x'`term'_se`i' = "[`se']"
							if (``x'`term'_p`i''<=.10) local `x'`term'_se`i' = "``x'`term'_se`i''*"
							if (``x'`term'_p`i''<=.05) local `x'`term'_se`i' = "``x'`term'_se`i''*"
							if (``x'`term'_p`i''<=.01) local `x'`term'_se`i' = "``x'`term'_se`i''*"
					}
				}
				else {
					local k = 0
					foreach x in "tpassonly" "cashassonly" "tpcashass" ///
					"1.tpassonly#c.`hetvar_`tab''" "1.cashassonly#c.`hetvar_`tab''" "1.tpcashass#c.`hetvar_`tab''" {
						local ++k
						local `k'`term'_b`i' = "."
						local `k'`term'_se`i' = ""
						local `k'`term'_p`i' = ""
					}						
				}
		}
	}
	local I = `i'
	preserve
		clear
		set obs `=`I'*4'
		forv i = 1/`=_N/4' {
			cap gen var = ""
			qui replace var = "`var`i''st" in `=`i'*4-3'
			qui replace var = "I.`var`i''st" in `=`i'*4-2'
			qui replace var = "`var`i''lt" in `=`i'*4-1'
			qui replace var = "I.`var`i''lt" in `=`i'*4'
			local k = 0
			foreach x in tpassonly cashassonly tpcashass {
				local ++k
				local j = `k' + 3
				cap gen `x'_b = .
					qui replace `x'_b = ``k'st_b`i'' in `=`i'*4-3'
					qui replace `x'_b = ``j'st_b`i'' in `=`i'*4-2'
					qui replace `x'_b = ``k'lt_b`i'' in `=`i'*4-1'
					qui replace `x'_b = ``j'lt_b`i'' in `=`i'*4'
				cap gen `x'_se = ""
					qui replace `x'_se = "``k'st_se`i''" in `=`i'*4-3'
					qui replace `x'_se = "``j'st_se`i''" in `=`i'*4-2'
					qui replace `x'_se = "``k'lt_se`i''" in `=`i'*4-1'
					qui replace `x'_se = "``j'lt_se`i''" in `=`i'*4'
				cap gen `x'_p = .
					qui replace `x'_p = ``k'st_p`i'' in `=`i'*4-3'
					qui replace `x'_p = ``j'st_p`i'' in `=`i'*4-2'
					qui replace `x'_p = ``k'lt_p`i'' in `=`i'*4-1'
					qui replace `x'_p = ``j'lt_p`i'' in `=`i'*4'
			}
		}
		export excel using "aer replication.xlsx", sheetreplace sheet("te7 `tab' raw") firstrow(var)
	restore
}		
exit


*******************
/* Table E.9 */
/* Impacts on baseline outcomes */
*******************

local dvs_e9  bl_asb_b bl_econ_b bl_tp_b bl_sc_b bl_mh_b bl_sa_b
	
	local round_st = "(round == 1)"
	local round_lt = "(round == 5)"

 	foreach tab in e9 { 
	local i = 0
	/* Set restrictions for short and long term surveys */
	foreach y in `dvs_`tab'' {
		local ++i
		local var`i' = "`y'"
		/* Loop over short term and long term */
		foreach term in st lt {
			/* Get treatment means mean */
			qui sum `y'  if unfound_wave == 0 & `round_`term'' & control == 1
				local `term'_controlm`i' = r(mean)
			qui sum `y'  if unfound_wave == 0 & `round_`term'' & tpassonly == 1
				local `term'_cbtm`i' = r(mean)
			qui sum `y'  if unfound_wave == 0 & `round_`term'' & cashassonly == 1
				local `term'_cashm`i' = r(mean)
			qui sum `y'  if unfound_wave == 0 & `round_`term'' & tpcashass == 1
				local `term'_bothm`i' = r(mean)
			if r(N) { 
					/* Run first regression */
					qui reg `y' tpassonly cashassonly tpcashass ${strata} if `round_`term'' & unfound_wave == 0, r	
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'1`term'_b`i' = _b[`x']
							local `x'1`term'_se`i' = _se[`x']
							local `x'1`term'_n`i'= e(N)
							qui testparm `x'
								local `x'1`term'_p`i' = r(p)
						}
						qui lincom tpcashass - tpassonly
							local tpdif`term'_b`i' = r(estimate)
							local tpdif`term'_se`i' = r(se)
							local tpdif`term'_p`i' = 2*ttail(e(df_r),abs(r(estimate)/r(se)))
						qui lincom tpcashass - cashassonly
							local cashdif`term'_b`i' = r(estimate)
							local cashdif`term'_se`i' = r(se)
							local cashdif`term'_p`i' = 2*ttail(e(df_r),abs(r(estimate)/r(se)))
				/* Format standard errors */
				foreach x in tpassonly1 cashassonly1 tpcashass1 ///
				tpdif cashdif 	  { 
						local se = round(``x'`term'_se`i'',.001)
						/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
						local dec = ""
						local dec = substr("`se'",strpos("`se'","."),.)
						if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
						if (strlen("`dec'")==3) local se = "`se'0"
						if (strlen("`dec'")==2) local se = "`se'00"
						if (strlen("`dec'")<2) local se = "`se'000"
						/* Add asterisks and brackets */
						local `x'`term'_se`i' = "[`se']"
						if (``x'`term'_p`i''<=.10) local `x'`term'_se`i' = "``x'`term'_se`i''*"
						if (``x'`term'_p`i''<=.05) local `x'`term'_se`i' = "``x'`term'_se`i''*"
						if (``x'`term'_p`i''<=.01) local `x'`term'_se`i' = "``x'`term'_se`i''*"
				}
			}
			else {
				local `term'_cm`i' = "."
				foreach x in tpassonly1 cashassonly1 tpcashass1 ///
				tpdif cashdif  {
					local `x'`term'_b`i' = "."
					local `x'`term'_se`i' = ""
				}
			}
		}
	}
	local I = `i'
	preserve
		clear
		qui set obs `=`I'*2'
		forv i = 1/`=_N/2' {
			cap gen var = ""
			qui replace var = "`var`i''st" in `=`i'*2-1'
			qui replace var = "`var`i''lt" in `=`i'*2'
			foreach t in control cbt cash both {
				cap gen `t'mean = .
				qui replace `t'mean = `st_`t'm`i'' in `=`i'*2-1'
				qui replace `t'mean = `lt_`t'm`i'' in `=`i'*2'
			}
			foreach x in tpassonly1 cashassonly1 tpcashass1 ///
			tpdif cashdif  {
				cap gen `x'_b = .
					qui replace `x'_b = ``x'st_b`i'' in `=`i'*2-1'
					qui replace `x'_b = ``x'lt_b`i'' in `=`i'*2'
				cap gen `x'_se = ""
					qui replace `x'_se = "``x'st_se`i''" in `=`i'*2-1'
					qui replace `x'_se = "``x'lt_se`i''" in `=`i'*2'
				cap gen `x'_p = ""
					qui replace `x'_p = "``x'st_p`i''" in `=`i'*2-1'
					qui replace `x'_p = "``x'lt_p`i''" in `=`i'*2'
			}
				cap gen n_total = ""
					qui replace n_total = "`tpassonly1st_n`i''" in `=`i'*2-1'
					qui replace n_total = "`tpassonly1lt_n`i''" in `=`i'*2'
			}
			gen order_1 = -1*mod(_n,2)+1
			gen order_2 = floor(_n/2)
			sort order_1 order_2
				
		export excel using "ITT tables.xlsx", sheetreplace sheet("t`tab' raw") firstrow(var)
	restore
	}
exit

*******************
/* Appendix F1 */
/* Validation sample, totals and attrition */
*******************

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
	export excel using "aer replication.xlsx", sheetreplace sheet("tf1 raw") firstrow(var)
restore
/* End of table */ 
exit


**********************************************************************************
* Tables F.2, F.3, F.4, and F.7 come from the JDE paper (Blattman et al. 2016).  *
**********************************************************************************


*******************
/* Table F5 */
/* Estimates of correlation b/w treatment and measurement error, no FE */
*******************

la var tpassonly "CBT"
la var cashassonly "Cash"
la var tpcashass "Both"
foreach x in steal marij gambl homeless video phone sensitive nonsensitive {
	/* Set counter */
	local i = 0
	/* Label variables */
	la var sdv_`x' "SDV Measure"
	foreach t in tpassonly cashassonly tpcashass {
		cap qui gen `x'X`t' = sdv_`x'*`t'
	}
	la var `x'Xtpassonly "CBT Interaction"
	la var `x'Xcashassonly "Cash Interaction"
	la var `x'Xtpcashass "Both Interaction"
	

	/* R2's regression -- NO FEs */
	
	local ++i
	local var`i' "R2s Regression, no fixed effects"
	local `x'_p`i' = 0
	/* Get DV mean */
	local ++i
	local var`i' "DV mean"
	qui sum `x'_sdv_e if !missing(sdv_`x')
	local `x'_b`i' = r(mean)
	local `x'_p`i' = 0
	
	qui svy: reg `x'_sdv_e sdv_`x' tpassonly cashassonly tpcashass ///
	`x'Xtpassonly `x'Xcashassonly `x'Xtpcashass 
		/* Recover parameters */
		foreach z in _cons sdv_`x' tpassonly cashassonly tpcashass ///
		`x'Xtpassonly `x'Xcashassonly `x'Xtpcashass {
			local ++i
				if "`z'" == "_cons" local var`i' "Constant"
				else local var`i': var la `z'
				local `x'_b`i' = _b[`z']
				local `x'_se`i' = _se[`z']
				qui test `z'
				local `x'_p`i' = r(p)		
		}	
	local ++i
	local var`i' "B0+B1"
	lincom _cons + sdv_`x'
		local `x'_b`i' = r(estimate)
		local `x'_se`i' = r(se)
		local `x'_p`i' = 2*ttail(r(df),r(estimate)/r(se))
	local ++i
	local var`i' "B2+B5"
	lincom tpassonly + `x'Xtpassonly
		local `x'_b`i' = r(estimate)
		local `x'_se`i' = r(se)
		local `x'_p`i' = 2*ttail(r(df),r(estimate)/r(se))
	local ++i
	local var`i' "B3+B6"
	lincom cashassonly + `x'Xcashassonly
		local `x'_b`i' = r(estimate)
		local `x'_se`i' = r(se)
		local `x'_p`i' = 2*ttail(r(df),r(estimate)/r(se))
	local ++i
	local var`i' "B4+B7"
	lincom tpcashass + `x'Xtpcashass
		local `x'_b`i' = r(estimate)
		local `x'_se`i' = r(se)
		local `x'_p`i' = 2*ttail(r(df),r(estimate)/r(se))
	
	
		
	/* Imposing our constraints */
	local ++i
	local var`i' "Imposing our constraints"
	local `x'_p`i' = 0
	/* Get DV mean */
	local ++i
	local var`i' "DV mean"
	qui sum `x'_sdv_e if !missing(sdv_`x')
	local `x'_b`i' = r(mean)
	local `x'_p`i' = 0
		/* Define Constraints */
		constraint 1 `x'Xtpassonly = 0
		constraint 2 `x'Xcashassonly = 0
		constraint 3 `x'Xtpcashass = 0
		constraint 4 sdv_`x' = 1
	qui svy: cnsreg `x'_sdv_e sdv_`x' tpassonly cashassonly tpcashass ///
	`x'Xtpassonly `x'Xcashassonly `x'Xtpcashass , c(1-4)
		/* Recover parameters */
		local us_`x'_n = e(N)
		foreach z in _cons sdv_`x' tpassonly cashassonly tpcashass ///
		`x'Xtpassonly `x'Xcashassonly `x'Xtpcashass {
			local ++i
				if "`z'" == "_cons" local var`i' "Constant"
				else local var`i': var la `z'
				local `x'_b`i' = _b[`z']
				local `x'_se`i' = _se[`z']
				qui test `z'
				local `x'_p`i' = r(p)	
		}
		
	** New R2 constraints
	local ++i
	local var`i' "New R2s Regression"
	local `x'_p`i' = 0
	/* Get DV mean */
	local ++i
	local var`i' "DV mean"
	qui sum `x'_sdv_e if !missing(sdv_`x')
	local `x'_b`i' = r(mean)
	local `x'_p`i' = 0
	
	qui svy: reg `x'_sdv_e sdv_`x'
		/* Recover parameters */
		foreach z in _cons sdv_`x' {
			local ++i
				if "`z'" == "_cons" local var`i' "Constant"
				else local var`i': var la `z'
				local `x'_b`i' = _b[`z']
				local `x'_se`i' = _se[`z']
				qui test `z'
				local `x'_p`i' = r(p)		
		}	
	
	
	local I = `i'
	
	/* Format standard errors */
	forv i = 1/`I' { 
			local se = round(``x'_se`i'',.001)
			/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
			local dec = ""
			local dec = substr("`se'",strpos("`se'","."),.)
			if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
			if (strlen("`dec'")==3) local se = "`se'0"
			if (strlen("`dec'")==2) local se = "`se'00"
			if (strlen("`dec'")<2) local se = "`se'000"
			/* Add asterisks and brackets */
			local `x'`term'_se`i' = "[`se']"
			if (``x'_p`i''<=.10) local `x'_se`i' = "``x'_se`i''*"
			if (``x'_p`i''<=.05) local `x'_se`i' = "``x'_se`i''*"
			if (``x'_p`i''<=.01) local `x'_se`i' = "``x'_se`i''*"
	}
	drop `x'X*
}
preserve
	clear
	set obs `=`I'*2'
	gen var = ""
	forv i = 1/`I' {
		qui replace var = "`var`i''" in `=2*`i'-1'
	}
	foreach x in steal marij gambl homeless video phone sensitive nonsensitive {
		qui gen `x' = ""
		forv i = 1/`I' {
			qui replace `x' = "``x'_b`i''" in `=2*`i'-1'
			qui replace `x' = "``x'_se`i''" in `=2*`i''
		}
	}
	drop if steal == "[0000]***"
	export excel using "aer replication.xlsx", sheetreplace sheet("tf5 raw") firstrow(var)
restore
exit

	*******************
	/* Appendix Table F6*/
	/* Correlation between treatment and response */
	*******************
	
	foreach var in tpassonly cashassonly tpcashass  {
		cap gen v_`var' = `var' * validated 
		la var v_`var' "Assigned to `var' and validation"
	}
	
	local i 0

	foreach x in steal marij gambl homeless video phone sensitive nonsensitive {
	
	/* Set counter */
	local ++i
	local var_`i' "`x'"
	local j 0
	
	/* Regress survey measure on validated measure */
	qui svy: reg `x'_sdv_e  tpassonly cashassonly tpcashass  ${cohorts} if validate==1
			foreach var in tpassonly cashassonly tpcashass {
				local ++j
				qui lincom `var'
					local diff_`i'_`j'= r(estimate)
					local se_`i'_`j' = r(se)
					local p_`i'_`j' = 2*ttail(e(df_r),abs(r(estimate)/r(se)))
				}
	qui svy: reg `x'_sdv_e  tpassonly cashassonly tpcashass  ${cohorts} 
			foreach var in tpassonly cashassonly tpcashass {
				local ++j
				qui lincom `var'
					local diff_`i'_`j'= r(estimate)
					local se_`i'_`j' = r(se)
					local p_`i'_`j' = 2*ttail(e(df_r),abs(r(estimate)/r(se)))
				}
	qui svy: reg sdv_`x' tpassonly cashassonly tpcashass  ${cohorts} 
			foreach var in tpassonly cashassonly tpcashass {
				local ++j
				qui lincom `var'
					local diff_`i'_`j'= r(estimate)
					local se_`i'_`j' = r(se)
					local p_`i'_`j' = 2*ttail(e(df_r),abs(r(estimate)/r(se)))
				}
				
			foreach n in _`i'_1 _`i'_2  _`i'_3 _`i'_4 _`i'_5 _`i'_6  _`i'_7 _`i'_8 _`i'_9 { 
					local se = round(`se`n'',.001)
					/* Fix rounding (Sometimes it rounds 1.234123 to 1.234000000001) */
					local dec = ""
					local dec = substr("`se'",strpos("`se'","."),.)
					if (strlen("`dec'")>4) local se = substr("`se'",1,strpos("`se'",".")+3)
					if (strlen("`dec'")==3) local se = "`se'0"
					if (strlen("`dec'")==2) local se = "`se'00"
					if (strlen("`dec'")<2) local se = "`se'000"
					/* Add asterisks and brackets */
					local se`n' = "[`se']"
					if (`p`n''<=.10) local se`n' = "`se`n''*"
					if (`p`n''<=.05) local se`n' = "`se`n''*"
					if (`p`n''<=.01) local se`n' = "`se`n''*"
			}
		}
	
	
	local J `j'
	local I `i'
	
	preserve
	clear
	set obs `I'
	
	qui gen var = ""
	forv i = 1/`I' {
		qui replace var = "`var_`i''" in `i'
	}
	
	forv j = 1/`J' {
		foreach v in diff se {
			qui gen `v'_`j' = ""
			forv i = 1/`I' {
				qui replace `v'_`j' = "``v'_`i'_`j''" in `i'
			}
		}
	}
	
	export excel using "aer replication.xlsx", sheetreplace sheet("tf6 raw") firstrow(var)
	
	restore
exit

	
*********************
/* Figures */
*********************

*********************
* Figure 1 - main 3 *
* ATE Line Graph *
*********************
preserve
	local round_st = "(round == 1)"
	local round_lt = "(round == 5)"
	local i = 0
	foreach y in fam_econ fam_asb mech_allexceptef {
		local ++i
		local var`i' = "`y'"
		/* Loop over short term and long term */
		foreach term in st lt {
					/* Run first regression */
					qui reg  `y'_`term'  tpassonly cashassonly tpcashass ${strata}  ${base} if `round_`term''  & unfound_wave==0, r
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'1`term'_b`i' = _b[`x']
							local `x'1`term'_se`i' = _se[`x']
							local `x'1`term'_n`i'= e(N)
							qui testparm `x'
								local `x'1`term'_p`i' = r(p)
			}
		}
	}
	
	local I = `i'
		clear
		qui set obs `=`I'*6'
		gen var = ""
		gen term = "st"
		gen treat = ""
		gen b = .
		gen se = .
		forv i = 1/`I' {

			local j = 0
			foreach x in  cashassonly1 tpassonly1 tpcashass1 {
				local ++j
					qui replace var = "`var`i''" if _n == `=`i'*6-6 + `j'' | _n == `=`i'*6-3 + `j''
					qui replace treat = "`x'" if _n == `=`i'*6-6 + `j'' | _n == `=`i'*6-3 + `j''
					qui replace term = "lt" in `=`i'*6-3 + `j''
					qui replace b = ``x'st_b`i'' in `=`i'*6-6 + `j''
					qui replace b = ``x'lt_b`i'' in `=`i'*6-3 + `j''
					qui replace se = ``x'st_se`i'' in `=`i'*6-6 + `j''
					qui replace se = ``x'lt_se`i'' in `=`i'*6-3 + `j''
			}
		}
/* Reverse the scaling of violence */
	qui replace b  = -b if var == "fam_asb" | var == "fam_substance"
gen y = _N/6 - ceil(_n/6) + 1
replace y = 2*y
qui replace y = y - 1 if term == "lt"
gen y2 = y - .5 if term == "st"
replace y2 = y + .5 if term == "lt"
replace y = y - .2 if term == "st"
replace y = y + .2 if term == "lt"
replace b = b + 2.1 if treat == "tpassonly1"
replace b = b + 1 if treat == "cashassonly1"
replace b = b + 3.2 if treat == "tpcashass1"

expand 2
bys var term treat: gen conf = b + (-1)^(_n) * se*1.96

	encode treat, g(t)
	encode term, g(el)
	encode var, g(v)
	levelsof t, l(t)
	levelsof el, l(el)
	levelsof v, l(v)
	local intervals ""
	local intervals_st ""
	local intervals_lt ""
	
		
	foreach x in `t' {
		foreach y in `el' {
			foreach z in `v' {
				if (`y' == 1) {
					local intervals `"`intervals' (li y conf if t == `x' & el == `y' & v == `z', lc(blue) lw(thick))"'
					local intervals_lt `"`intervals_lt' (li y2 conf if t == `x' & el == `y' & v == `z', lc(blue) lw(thick))"'
				}
				if (`y' == 2) {
					local intervals `"`intervals' (li y conf if t == `x' & el == `y' & v == `z', lc(midgreen))"'
					local intervals_st `"`intervals_st' (li y2 conf if t == `x' & el == `y' & v == `z', lc(midgreen))"'
				}
			}
		}
	}
graph set window fontface "Times New Roman"

tw  (sc y b if el == 1, m(S) mcolor(blue)) ///
	(sc y b if el == 2, m(O) mcolor(midgreen)) ///
	`intervals' ///
	, xline(.8 1 1.2 1.4 1.6 1.9 2.1 2.3 2.5 2.7 3 3.2 3.4 3.6 3.8, lc(gs14)) ///
	yscale(range(0 6)) xscale(range(.5 3.2)) ///
	xmlabel(.8 "-.2" 1 "0" 1.2 ".2" 1.4 ".4" 1.6 ".6" 1.9 "-.2" 2.1 "0" 2.3 ".2" 2.5 ".4" 2.7 ".6" 3 "-.2" 3.2 "0" 3.4 ".2" 3.6 ".4" 3.8 ".6", labgap(*.8) labsize(*1)) ///
	xlabel(1 "Cash only" 2.1 "Therapy only" 3.2 "Both", labgap(*3) labsize(*.8))  ///
	ylabel(1.3 "outcomes" 1.6 "All intermediary" 3.1 "behaviors" 3.4 "antisocial"  3.7 "Reduction in" 5.5 "Economic", angle(horizontal) noticks) scheme(s1color) ///
	legend(order (2 1) label(2 "2-5 weeks") label(1 "12-13 months") ring(0) position(6) size(*.8)) aspectratio(.6)  ysize(7.5) xsize(12) ///
	ytitle("") xtitle("Impact by treatment arm, standard deviations") ///
	/* Economic */								 	///
	text(5.55 1.60 "p < 0.001 / <0.001", place(c)  size(small))   ///
	text(5.55 2.25 "p = 0.073 / 0.199", place(c)  size(small)) 	///
	text(5.55 3.7 "p < 0.001 / <0.001", place(c)  size(small)) 	///
	text(4.90 1.0 "p = 0.984 / 1.000", place(c)  size(small))      ///
	text(4.90 2.15 "p = 0.533 / 0.904", place(c)  size(small)) 		///
	text(4.90 3.25 "p = 0.478 / 0.904", place(c)  size(small)) 	///
	/* Antisocial behaviors */ 						///
	text(3.55 1.1 "p = 0.385 / 0.391", place(c)  size(small)  )      ///
	text(3.55 2.35 "p = 0.005 / 0.026", place(c)  size(small)) 	///
	text(3.55 3.48 "p = 0.001 / 0.004", place(c)  size(small)) 	///
	text(2.90 .88 "p = 0.175 / 0.681", place(c)  size(small))      ///
	text(2.90 2.1 "p = 0.373 / 0.878", place(c)  size(small)) 		///
	text(2.90 3.45 "p = 0.005 / 0.037", place(c)  size(small))   ///
	/* All mechanisms	*/							///
	text(1.55 1.12 "p = 0.163 / 0.287", place(c)  size(small))      ///
	text(1.55 2.3 "p = 0.054 / 0.194", place(c)  size(small)) 		///
	text(1.55 3.6 "p < 0.001 / <0.001", place(c)  size(small)) 	///
	text(0.90 1 "p = 0.985 / 1.000", place(c)  size(small))     	///
	text(0.90  2.2 "p = 0.211 / 0.713", place(c)  size(small)) 	///
	text(0.90 3.45 "p = 0.003 / 0.028", place(c)  size(small))
	
graph export "ATElinegraph - 3 main families.png", replace width(2008)
restore


*********************
* Figure 1 - other 5 *
* ATE Line Graph *
*********************
preserve
	local round_st = "(round == 1)"
	local round_lt = "(round == 5)"
	local i = 0
	foreach y in timepref selfcontrolnolo fam_identity fam_mental fam_substance fam_network {
		local ++i
		local var`i' = "`y'"
		/* Loop over short term and long term */
		foreach term in st lt {
					/* Run first regression */
					qui reg  `y'_`term'  tpassonly cashassonly tpcashass ${strata}  ${base} if `round_`term''  & unfound_wave==0, r
						/* Recover Coefficients, standard errors, and p-values */
						foreach x in tpassonly cashassonly tpcashass {
							local `x'1`term'_b`i' = _b[`x']
							local `x'1`term'_se`i' = _se[`x']
							local `x'1`term'_n`i'= e(N)
							qui testparm `x'
								local `x'1`term'_p`i' = r(p)
			}
		}
	}
	
	local I = `i'
		clear
		qui set obs `=`I'*6'
		gen var = ""
		gen term = "st"
		gen treat = ""
		gen b = .
		gen se = .
		forv i = 1/`I' {

			local j = 0
			foreach x in  cashassonly1 tpassonly1 tpcashass1 {
				local ++j
					qui replace var = "`var`i''" if _n == `=`i'*6-6 + `j'' | _n == `=`i'*6-3 + `j''
					qui replace treat = "`x'" if _n == `=`i'*6-6 + `j'' | _n == `=`i'*6-3 + `j''
					qui replace term = "lt" in `=`i'*6-3 + `j''
					qui replace b = ``x'st_b`i'' in `=`i'*6-6 + `j''
					qui replace b = ``x'lt_b`i'' in `=`i'*6-3 + `j''
					qui replace se = ``x'st_se`i'' in `=`i'*6-6 + `j''
					qui replace se = ``x'lt_se`i'' in `=`i'*6-3 + `j''
			}
		}
/* Reverse the scaling of violence */
	qui replace b  = -b if var == "fam_asb" | var == "fam_substance"
gen y = _N/6 - ceil(_n/6) + 1
replace y = 2*y
qui replace y = y - 1 if term == "lt"
gen y2 = y - .5 if term == "st"
replace y2 = y + .5 if term == "lt"
replace y = y - .2 if term == "st"
replace y = y + .2 if term == "lt"
replace b = b + 2.1 if treat == "tpassonly1"
replace b = b + 1 if treat == "cashassonly1"
replace b = b + 3.2 if treat == "tpcashass1"

expand 2
bys var term treat: gen conf = b + (-1)^(_n) * se*1.96

	encode treat, g(t)
	encode term, g(el)
	encode var, g(v)
	levelsof t, l(t)
	levelsof el, l(el)
	levelsof v, l(v)
	local intervals ""
	local intervals_st ""
	local intervals_lt ""
	
		
	foreach x in `t' {
		foreach y in `el' {
			foreach z in `v' {
				if (`y' == 1) {
					local intervals `"`intervals' (li y conf if t == `x' & el == `y' & v == `z', lc(blue) lw(thick))"'
					local intervals_lt `"`intervals_lt' (li y2 conf if t == `x' & el == `y' & v == `z', lc(blue) lw(thick))"'
				}
				if (`y' == 2) {
					local intervals `"`intervals' (li y conf if t == `x' & el == `y' & v == `z', lc(midgreen))"'
					local intervals_st `"`intervals_st' (li y2 conf if t == `x' & el == `y' & v == `z', lc(midgreen))"'
				}
			}
		}
	}
graph set window fontface "Times New Roman"

tw  (sc y b if el == 1, m(S) mcolor(blue)) ///
	(sc y b if el == 2, m(O) mcolor(midgreen)) ///
	`intervals' ///
	, xline(.8 1 1.2 1.4 1.6 1.9 2.1 2.3 2.5 2.7 3 3.2 3.4 3.6 3.8, lc(gs14)) ///
	yscale(range(0 12)) xscale(range(.5 3.2)) ///
	xmlabel(.8 "-.2" 1 "0" 1.2 ".2" 1.4 ".4" 1.6 ".6" 1.9 "-.2" 2.1 "0" 2.3 ".2" 2.5 ".4" 2.7 ".6" 3 "-.2" 3.2 "0" 3.4 ".2" 3.6 ".4" 3.8 ".6", labgap(*.8) labsize(*1)) ///
	xlabel(1 "Cash only" 2.1 "Therapy only" 3.2 "Both", labgap(*3) labsize(*.8))  ///
	ylabel(1.2 "Social network"  3.1 "substance abuse" 3.6 "Reduction in" 5.05 "and mental health" 5.55 "Self regard" 7.1 "and values" 7.6 "Identity" 9.5 "Self control" 11.5 "Time preferences", angle(horizontal) noticks) scheme(s1color) ///
	legend(order (2 1) label(2 "2-5 weeks") label(1 "12-13 months") ring(0) position(6) size(*.68)) aspectratio(.6)  ysize(6.5) xsize(12) ///
	ytitle("") xtitle("Impact by treatment arm, standard deviations") ///
	/* Time preferences*/								 	///
	text(11.55 1.08 "p = 0.476 / 0.833", place(c)  size(vsmall))   ///
	text(11.55 2.28 "p = 0.068 / 0.419", place(c)  size(vsmall)) 	///
	text(11.55 3.52 "p = 0.001 / 0.019", place(c)  size(vsmall)) 	///
	text(10.85 1.12 "p = 0.303 / 0.952", place(c)  size(vsmall))      ///
	text(10.85 2.25 "p = 0.144 / 0.826", place(c)  size(vsmall)) 		///
	text(10.85 3.40 "p = 0.047 / 0.464", place(c)  size(vsmall)) 	///
	/* Self control */								 	///
	text(9.5 .85 "p = 0.159 / 0.595", place(c)  size(vsmall))   ///
	text(9.5 2.20 "p = 0.383 / 0.833", place(c)  size(vsmall)) 	///
	text(9.5 3.25 "p = 0.696 / 0.833", place(c)  size(vsmall)) 	///
	text(8.85 1 "p = 0.794 / 0.992", place(c)  size(vsmall))      ///
	text(8.85 2.25 "p = 0.080 / 0.631", place(c)  size(vsmall)) 		///
	text(8.85 3.45 "p = 0.011 / 0.154", place(c)  size(vsmall)) 	///
	/* Identity */								 	///
	text(7.55 1.20 "p = 0.031 / 0.259", place(c)  size(vsmall))   ///
	text(7.55 2.30 "p = 0.043 / 0.319", place(c)  size(vsmall)) 	///
	text(7.55 3.45 "p = 0.006 / 0.067", place(c)  size(vsmall)) 	///
	text(6.85 .95 "p = 0.426 / 0.962", place(c)  size(vsmall))      ///
	text(6.85 2.10 "p = 0.699 / 0.992", place(c)  size(vsmall)) 		///
	text(6.85 3.30 "p = 0.211 / 0.904", place(c)  size(vsmall)) 	///
	/* Mental health */								 	///
	text(5.53 1.15 "p = 0.139 / 0.582", place(c)  size(vsmall))   ///
	text(5.53 2.20 "p = 0.222 / 0.681", place(c)  size(vsmall)) 	///
	text(5.53 3.55 "p < 0.001 / 0.004", place(c)  size(vsmall)) 	///
	text(4.85 .95 "p = 0.707 / 0.992", place(c)  size(vsmall))      ///
	text(4.85 2.15 "p = 0.724 / 0.992", place(c)  size(vsmall)) 		///
	text(4.85 3.35 "p = 0.024 / 0.287", place(c)  size(vsmall)) 	///
	/* Substance abuse */								 	///
	text(3.53 1.03 "p = 0.407 / 0.833", place(c)  size(vsmall))   ///
	text(3.53 2.33 "p < 0.001 / 0.006", place(c)  size(vsmall)) 	///
	text(3.53 3.35 "p = 0.006 / 0.067", place(c)  size(vsmall)) 	///
	text(2.85 0.95 "p = 0.305 / 0.952", place(c)  size(vsmall))      ///
	text(2.85 2.16 "p = 0.282 / 0.951", place(c)  size(vsmall)) 		///
	text(2.85 3.23 "p = 0.335 / 0.952", place(c)  size(vsmall)) 	///
	/* Network */								 	///
	text(1.53 1.10 "p = 0.076 / 0.422", place(c)  size(vsmall))   ///
	text(1.53 2.25 "p = 0.018 / 0.178", place(c)  size(vsmall)) 	///
	text(1.53 3.53 "p < 0.001 / <0.001", place(c)  size(vsmall)) 	///
	text(0.85 0.98 "p = 0.632 / 0.992", place(c)  size(vsmall))      ///
	text(0.85 2.15 "p = 0.496 / 0.971", place(c)  size(vsmall)) 		///
	text(0.85 3.35 "p = 0.145 / 0.826", place(c)  size(vsmall)) 
	
graph export "ATElinegraph - 8 mechanisms.png", replace  width(2008)
	
restore 
exit

*************************
* Figure A1 *
* Attendance Plot *
*************************	
graph set window fontface "Times New Roman"
hist attend_n if round == 1 , gap(20) ylab(,nogrid) discrete percent xtitle("Number of classes attended") ///
	ytitle("% of participants") graphregion(color(white)) bgcolor(white) color(gs0)
graph export attendancedistribution.pdf, replace fontface("Times")
exit


	
