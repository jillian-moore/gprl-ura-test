/***************************************************************************
*			Title: STYL Construction Files
*			Output: 
*			Date: 
****************************************************************************/
clear all 
cap log close
set linesize 180 
set maxvar 10000

*Patryk
	gl UY "C:/Users/pperkowski/Dropbox/STYL DATA/STYL Data Posting - Final"
	
// DECLARE GLOBALS
# delimit ;
	gl dvs_3 "badbehavior_index drugssellever stealnb disputes_all_z carryweapon arrested asbhostilstd 
							domabuse_z";
	gl dvs_4 "success profitsump99avg7d wealth_indexstd cstot2wusd 
							savstockp99 homeless
							bizexptotp99 bizstocktotp99 
							houravg7d victimany";	
	gl dvs_6 "personalitystd
						impulsivestd 
						conscientiousstd
						gritstd 
						rewardrespstd 
					  timepref
						timepref_p
						timepref_t
					  violatt 
						attviolencestd  
						attcriminalitystd 
						politicalviolstd";
						
	gl dvs_7 "personalitystdg15 personalitystdle15
					violatt_g15 violatt_le15
					personalitystdg1 personalitystdle1
					violatt_g1 violatt_le1";
	
	gl dvs_8 "prosocialindex
					neuroticstd
					locuscontrstd
					selfesteemstd
					appearanceindex
					subabuse
					socialnetwork
						peerqualitystd 
						famsupportindex
						rel_commanders
						patronlvl 
					wellbeing
					ef_score";
					
		gl dvs_d6 "personalitystd timepref ef_score
							sctp scef sctpef";
		
		gl dvs_e7 "houravg7d nonaghighhouravg7d nonagbizhouravg7d nonagwagehouravg7d
							agriculhouravg7d illicithouravg7d";
							
gl dvs_d1 " badbehavior_index 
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
											
				
			gl dvs_d2 "personalitystd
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
					  
			gl dvs_d4 "	violatt 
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
							pvhyppalpaid200ldwcheat";	
							
			gl dvs_d5 "prosocialindex
						groups 
						groupleadindex
							leader bigman groupcommleader startgroup_resc
						publicgoodcontrnumb 
						trustindex
							trustrelatives_resc trusttleader_resc trustngos_resc trustipal_resc
							thinkbad_resc baddream_resc badagain_resc badbody_resc  badaway_resc
					neuroticstd
							nrtc_sad_resc nrtc_worry_resc nrtc_threaten_resc nrtc_offend_resc 
							nrtc_stress_resc nrtc_disturb_resc nrtc_relax_resc nrtc_bother_resc
					locuscontrstd
							lc_choicesfuture_resc lc_nocontrol_resc lc_bizluck_resc lc_tryhard_resc 
							lc_planswork_resc lc_badluck_resc lc_peoplestreets_resc lc_success_resc
					selfesteemstd
							se_satisfied_resc  se_useless_resc se_fail_resc se_respect_resc 
							se_goodperson_resc se_good4nothing_resc se_bizwell_resc se_notproud_resc
					appearanceindex
							clothescond_resc shoecond_resc breath_resc cleanface_resc 
							hair_resc fingernails_resc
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
					wellbeing
						laddernow
						subwellbeing
							happiness satisfaction health
						relwellbeing
							ladderrich ladderresp ladderpower ladderaccess
					ef_score
							ef_arrowtime A_2timesec_resid A_3timesec_resid
							ef_arrowerror  A_2error_resid A_3error_resid
							ef_maze maze3firsttouch_std maze3backtrack_std_resc
							backdigscore_resid";
							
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
				
			#delimit cr; 
			
// OPEN DATASET

	use "$UY/data/STYL_Label", clear
	
		gen drugsell2w_b= .
		gen time_decl_waitexam3dys_e=.
		
	drop surveylength_b
	
//  CLEANING IMPOSSIBLE VALUES
 
	* Negative Value
		replace landtown_e=1 if landtown_e==-1
	* the question was how many time did you eat? and they answer how much they paid. we replace with missing
		replace foodckshprice3dx_e = . if foodckshprice3dx_e == 50 | foodckshprice3dx_e ==100
		replace foodckshpgb3dx_e = . if foodckshpgb3dx_e == 60 | foodckshpgb3dx_e==125
	* number of room. Obviously a wrong value
		replace rooms_e="5" if rooms_e=="5 rooms"
		destring rooms_e, replace force
		replace rooms_e = . if rooms_e ==560
	* nb of hours they spent selling drugs. 
		replace drugsell4whrs_b= . if drugsell4whrs_b==6000
	* prostitution
		replace prostitution2wx_e="10" if prostitution2wx_e=="10+"
		destring prostitution2wx_e, replace force
 
// CONVERSION TO USD

	foreach x in shop4wprof table4wprof buysell4wprof pettytrade4wprof trade4wprof office4wprof carload4wprof /// 
		carwash4wprof moto4wprof carryload4wprof guard4wprof houseclswp4wprof scavenge4wprof beg4wprof farm4wprof  /// 
		drugsell4wprof stealing4wprof contract4wprof gambling4wprof smallbiz4wprof constr4wprof fish4wprof  /// 
		goldrubber4wprof drinkboozedamt drinkbeerwinexamt drinkginxamt druggrassdamt drugntgrss4wamt drugntgrss7damt /// 
		savingsamt savesusuamt saveclubamt savebankamt savewpersonamt savewselfamt saveothamt     /// 
		shop4wcash shop7dcash shop1dcash save4w cash7d save7d table4wcash buysell4wcash buysell7dcash buysell1dcash ///
		pettytrade4wcash pettytrade7dcash pettytrade1dcash trade4wcash trade7dcash trade1dcash office4wcash ///
		office7dcash office1dcash carload4wcash carload7dcash carload1dcash carwash4wcash scavenge1dcash   ///
		carwash7dcash carwash1dcash moto4wcash moto7dcash moto1dcash carryload4wcash carryload7dcash  ///
		carryload1dcash guard4wcash guard7dcash guard1dcash houseclswp4wcash scavenge4wcash scavenge7dcash  ///
		farm4wcash farm7dcash farm1dcash drugsell4wcash drugsell7dcash drugsell1dcash contract4wcash contract7dcash   ///
		cash4w  stealing4wcash stealing7dcash  stealing1dcash gambling4wcash  gambling7dcash  /// 
		gambling1dcash smallbiz4wcash  smallbiz7dcash smallbiz1dcash constr4wcash constr7dcash constr1dcash  /// 
		fish4wcash fish7dcash fish1dcash goldrubber4wcash goldrubber7dcash goldrubber1dcash   ///
		beg4wcash beg7dcash beg1dcash   contract1dcash	other4wcash other7dcash other1dcash {		
			gen `x'usd_b = `x'_b if `x'unit_b ==2
			replace `x'usd_b = `x'_b/70 if `x'unit_b ==1
			move `x'usd_b `x'_b
	}
	
 
	foreach x in ptrn4wamt ptrneveramt contract4wcash contract7dcash contract7dprof contractprev7dcash contractprev7dprof contract2winventoryamt  ///
		contract2wequipmentamt contract2wmaterialsamt contract2wbizstructamt contractmercsval contractequipval contractrawmatval contractstructval  ///
		inventoryamt inventory7damt materialsamt equipmentamt equipmentothamt bizrentamt bizrent1mcost bizstorageamt bizstructamt bizfeesamt bizsectyamt ///
		bizemployeesamt bizcorruptionamt biztransportamt bizotheramt drinkboozedamt druggrassdamt drugntgrssdamt drugtablet4wamt drughard4wamt  ///
		savesusuamt saveclubamt savebankamt savewpersonamt savewselfamt saveothamt saveuseamt cash4w cash7d save7d cashprev7d saveprev7d  ///
		houseclswpmercsval buysell4wcash  drugsell7dprof save4w shopequipval buysell7dcash buysell7dprof tableprev7dcash tradeprev7dprof /// 
		shop7dcash shop7dprof shopprev7dcash shopprev7dprof shop4wcash shopmercsval shoprawmatval shopstructval table7dcash table7dprof  ///
		tableprev7dprof table4wcash tablemercsval tableequipval tablerawmatval tablestructval buysellprev7dcash buysellprev7dprof buysellmercsval  ///
		buysellequipval buysellrawmatval buysellstructval pettytrade7dcash pettytrade7dprof pettytradeprev7dprof pettytrade4wcash pettytrademercsval ///
		tradeequipval scavengeprev7dcash pettytradeprev7dcash tradeprev7dcash officeprev7dcash officeprev7dprof  carloadequipval /// 
		pettytradeequipval pettytraderawmatval pettytradestructval trade7dcash trade7dprof traderawmatval tradestructval office7dcash office7dprof  ///
		office4wcash officemercsval trade4wcash trademercsval houseclswpprev7dcash   officeequipval officerawmatval officestructval carloadmercsval  ///
		carload7dcash carload7dprof carloadprev7dcash carloadprev7dprof carload4wcash carloadrawmatval carloadstructval carwash7dcash  ///
		carwashequipval carwashrawmatval carryload7dcash carryload7dprof guard7dprof guardprev7dcash  houseclswpprev7dprof houseclswp4wcash   ///  
		carwash7dprof carwashprev7dcash carwashprev7dprof carwash4wcash carwashmercsval carwashstructval moto7dcash moto7dprof motoprev7dcash  ///
		motoprev7dprof moto4wcash motomercsval motoequipval motorawmatval motostructval carryloadprev7dcash carryloadprev7dprof carryload4wcash  ///
		carryloadmercsval carryloadequipval carryloadrawmatval carryloadstructval guard7dcash guardprev7dprof guard4wcash guardmercsval  ///
		guardequipval guardrawmatval guardstructval houseclswp7dcash houseclswp7dprof houseclswpequipval houseclswprawmatval houseclswpstructval  ///
		scavenge7dcash scavenge7dprof beg7dprof begprev7dcash farmmercsval farmequipval drugsellrawmatval stealingstructval /// 
		scavengeprev7dprof scavenge4wcash scavengemercsval begprev7dprof beg4wcash scavengeequipval scavengerawmatval scavengestructval beg7dcash  ///
		begmercsval begequipval begrawmatval begstructval farmrawmatval farmstructval farm7dcash farm7dprof farmprev7dcash farmprev7dprof farm4wcash ///
		drugsell7dcash drugsellprev7dcash drugsellstructval     drugsellprev7dprof drugsell4wcash drugsellmercsval drugsellequipval  ///
		shop2winventoryamt shop2wequipmentamt shop2wmaterialsamt shop2wbizstructamt stealingmercsval  stealingequipval  stealingrawmatval   ///
		stealing4wcash  stealing7dcash  stealing7dprof  stealingprev7dcash  stealingprev7dprof stealing2winventoryamt  stealing2wequipmentamt   ///
		gambling4wcash  gambling7dcash  gambling7dprof  gamblingprev7dcash  gamblingprev7dprof  gambling2winventoryamt  gambling2wequipmentamt   ///
		gambling2wmaterialsamt  gambling2wbizstructamt stealing2wmaterialsamt  stealing2wbizstructamt farm2wbizstructamt drugsell2winventoryamt  ///
		gamblingmercsval  gamblingequipval  gamblingrawmatval  gamblingstructval  goldrubberrawmatval  goldrubberstructval  other4wcash   ///
		smallbiz4wcash  smallbiz7dcash  smallbiz7dprof  smallbizprev7dcash  smallbizprev7dprof	smallbiz2winventoryamt  smallbiz2wequipmentamt  ///
		smallbiz2wmaterialsamt  smallbiz2wbizstructamt constrprev7dprof buysell2wmaterialsamt buysell2wbizstructamt ///
		smallbizmercsval  smallbizequipval  smallbizrawmatval  smallbizstructval constr4wcash  constr7dcash  constr7dprof  constrprev7dcash   ///
		constr2winventoryamt  constr2wequipmentamt  constr2wmaterialsamt  constr2wbizstructamt  constrmercsval  ///
		constrequipval  constrrawmatval  constrstructval  goldrubber4wcash  goldrubber7dcash  goldrubber7dprof ///
		fish4wcash   fish7dcash  fish7dprof  fishprev7dcash  fishprev7dprof  fish2winventoryamt  fish2wequipmentamt  ///
		fish2wmaterialsamt  fish2wbizstructamt  fishmercsval  fishequipval  fishrawmatval  fishstructval  ///
		goldrubberprev7dcash  goldrubberprev7dprof  goldrubber2winventoryamt  goldrubber2wequipmentamt  ///
		goldrubber2wmaterialsamt  goldrubber2wbizstructamt  goldrubbermercsval  goldrubberequipval  ///
		other7dcash  other7dprof  otherprev7dcash  otherprev7dprof  other2winventoryamt  other2wequipmentamt  ///
		other2wmaterialsamt  other2wbizstructamt  othermercsval  otherequipval  otherrawmatval  otherstructval  ///
		table2winventoryamt table2wequipmentamt table2wmaterialsamt table2wbizstructamt buysell2winventoryamt buysell2wequipmentamt  ///
		pettytrade2winventoryamt pettytrade2wequipmentamt pettytrade2wmaterialsamt pettytrade2wbizstructamt trade2winventoryamt trade2wequipmentamt  ///
		office2winventoryamt office2wequipmentamt office2wmaterialsamt office2wbizstructamt carload2winventoryamt carload2wequipmentamt  ///
		carload2wmaterialsamt carload2wbizstructamt trade2wmaterialsamt trade2wbizstructamt scavenge2wmaterialsamt scavenge2wbizstructamt /// 
		carwash2winventoryamt carwash2wequipmentamt carwash2wmaterialsamt carwash2wbizstructamt moto2winventoryamt moto2wequipmentamt  ///
		moto2wmaterialsamt moto2wbizstructamt carryload2winventoryamt guard2wbizstructamt houseclswp2winventoryamt  ///
		carryload2wequipmentamt carryload2wmaterialsamt carryload2wbizstructamt guard2winventoryamt guard2wequipmentamt guard2wmaterialsamt  ///
		houseclswp2wequipmentamt houseclswp2wmaterialsamt houseclswp2wbizstructamt scavenge2winventoryamt scavenge2wequipmentamt  ///
		beg2winventoryamt beg2wequipmentamt beg2wmaterialsamt beg2wbizstructamt farm2winventoryamt farm2wequipmentamt farm2wmaterialsamt  ///
		drugsell2wequipmentamt drugsell2wmaterialsamt drugsell2wbizstructamt     {
			gen `x'usd_e = `x'_e if `x'unit_e ==2
			replace `x'usd_e = `x'_e/70 if `x'unit_e ==1
			move `x'usd_e `x'_e
	}
	 
	* la var	 
		la var cash4wusd_b "How much cash did you get from work in total in the last 4 weeks (USD)?"
		la var cash7dusd_b "How much cash did you get from work in total in the last 7days (USD)?"
	 
	* Rename savings variables 	
		ren save7dusd_e saveusd7d_e
		ren saveprev7dusd_e saveusdprev7d_e
		
	* For phase 2 Baseline and phase 1 3w, we asked directly the LD amount	
		replace druggrassdamtusd_b = druggrassdamtld_b/70 if p2==1
		replace druggrassdamtusd_e = druggrassdamtld_e/70 if p1_e3wks ==1 
		
			
// CONVERT TIME VARIABLES  HOURS MINUTES AM/PM

	* Conversion from "9:07 AM" to 3 variables Hours, Minutes, AM/PM
		foreach var in wg_g1h  wg_cclfinaltime wg_cclwatertime {
			split  `var'_b, parse(:) gen(`var'_b)
			split  `var'_b2, parse() gen(`var'_b2)
			destring  `var'_b1 `var'_b21, replace
			drop  `var'_b2
			ren `var'_b1 `var'h_b
			ren `var'_b21 `var'm_b
			ren  `var'_b22  `var'apm_b
			move `var'h_b `var'_b
			move  `var'm_b  `var'_b
			move  `var'apm_b  `var'_b
		}
 
	* Conversion from "12/30/1899 9:59:00" to Hours, Minutes, AM/PM
		
		* Endline
		foreach x in  dg_time1 dg_time2 sdchoosechecktime dg_starttime datestart cclendtime { 
			split `x'_e, parse()
			split `x'_e2, parse(:) 

			ren `x'_e21 `x'h_e
			ren `x'_e22 `x'm_e
				
			destring `x'h_e `x'm_e, replace
			
			move `x'h_e `x'_e
			move `x'm_e `x'_e
			
			drop  `x'_e2 `x'_e23 `x'_e1
		}	
		
		* Baseline  
		foreach x in  sdchoosechecktime datestart timeend { 
			split `x'_b, parse()
			split `x'_b2, parse(:) 

			ren `x'_b21 `x'h_b
			ren `x'_b22 `x'm_b
				
			destring `x'h_b `x'm_b, replace
			
			move `x'h_b `x'_b
			move `x'm_b `x'_b
			
			drop  `x'_b2 `x'_b23 `x'_b1
		}	
	 	 
	* Clean gstarttime_b
		
		* p1 looks like this 10:02 AM
 
			split  gstarttime_b if p1==1 , parse(:) gen(gstarttime_b)
			split  gstarttime_b2 if p1==1, parse() gen(gstarttime_b2)
			destring  gstarttime_b1 gstarttime_b21, replace
			ren  gstarttime_b22  gstarttimeapm_b
			ren gstarttime_b1 gstarttimeh_b
			ren gstarttime_b21 gstarttimem_b
			drop  gstarttime_b2
			move gstarttimeh_b   gstarttime_b
			move  gstarttimem_b  gstarttime_b
			move  gstarttimeapm_b  gstarttime_b

		* p2 looks like this: 12/30/1899 9:37:00
		
			split gstarttime_b if p2==1, parse() gen(gstarttime_b_2)
			split gstarttime_b_22 if p2==1, parse(:) gen(gstarttime_b_2_2)
			destring gstarttime_b_2_21 gstarttime_b_2_22, replace
			move  gstarttime_b_2_21 gstarttime_b
			move gstarttime_b_2_22 gstarttime_b
			replace gstarttimeh_b = gstarttime_b_2_21 if p2==1
			replace gstarttimem_b = gstarttime_b_2_22 if p2==1
			
			replace gstarttimeapm_b ="AM" if gstarttimeh_b ==9 | gstarttimeh_b ==10 | gstarttimeh_b ==11
		 
			replace gstarttimeapm_b = "PM" if gstarttimeh_b ==12 | gstarttimeh_b ==13 | gstarttimeh_b ==14 |gstarttimeh_b ==15 | gstarttimeh_b ==16 | gstarttimeh_b ==17 |gstarttimeh_b ==18
			replace gstarttimeh_b = 1 if gstarttimeh_b ==13 
			replace gstarttimeh_b = 2 if gstarttimeh_b ==14
			replace gstarttimeh_b = 3 if gstarttimeh_b ==15 
			replace gstarttimeh_b = 4 if gstarttimeh_b ==16 
			replace gstarttimeh_b = 5 if gstarttimeh_b ==17
			replace gstarttimeh_b = 6 if gstarttimeh_b ==18

			drop gstarttime_b_21  gstarttime_b_2_23 gstarttime_b_22
			drop gstarttime_b_2_21 gstarttime_b_2_22 gstarttime_b
 
	* Conversion from "1:02:54" to 3 variables Minutes, Second, Millisecondes

		* In this case, we already created the variables `x'm_b `x's_b `x'ms_b in phase2, we just have to populate them
			foreach x in  g4b g4d g4f g2c g3m1a g3m1e g3m2a g3m2e g3m3a g3m3e g5g1e g5g2e g5g3e g5g4e g5g5e{
				split `x'_b , parse(:)
				destring `x'_b1 `x'_b2 `x'_b3, replace
				replace `x'm_b = `x'_b1 if p1==1
				replace `x's_b = `x'_b2 if p1==1
				replace `x'ms_b = `x'_b3 if p1==1
				drop `x'_b `x'_b1 `x'_b2 `x'_b3
			}
			
		* In this case, phase 2 entered the number of second while in phase 1 we entered "0:16:06"
			split g6c_b if p1==1, parse(:)
			replace g6c_b = "" if  p1==1
			destring g6c_b g6c_b1  g6c_b2  g6c_b3, replace
			replace  g6c_b = 60 if g6c_b1== 1 & p1==1
			replace  g6c_b = g6c_b2 if p1==1 & g6c_b1==0
			drop g6c_b1 g6c_b2 g6c_b3

				
	// GENERATE  `x'sec
				
		* Here we create the variables `x'sec which is equal to min*60 + sec + millisec/1000
	 
			* Endline
			foreach x in g3m1a g3m1e g3m2a g3m2e g3m3a g3m3e {
				 
				gen  `x'mtos_e =  `x'm_e *60
				gen  `x'mstos_e  =  `x'ms_e /1000
			
				egen  `x'sec_e  = rowtotal ( `x'mtos_e   `x's_e   `x'mstos_e )
				replace `x'sec_e  = . if  `x'm_e  ==. &  `x's_e  ==.
				drop  `x'mtos_e   `x'mstos_e 
				
				egen `x'secstd_e  =std(`x'sec_e )
			}
		
			* Baseline
			foreach x in g5g1e  g5g2e g5g3e g5g4e g5g5e g3m1a g3m1e g3m2a g3m2e g3m3a g3m3e  {
			 
				gen  `x'mtos_b =  `x'm_b*60
				gen  `x'mstos_b =  `x'ms_b/1000
			 
				egen  `x'sec_b = rowtotal ( `x'mtos_b  `x's_b  `x'mstos_b)
				replace `x'sec_b = . if  `x'm_b ==. &  `x's_b ==.
				drop  `x'mtos_b  `x'mstos_b
				
				egen `x'secstd_b =std(`x'sec_b)
			}
 
** SURVEY AND GAME START AND END **
 	
	* Some missing observation	
		tab1  p1_e3wks p1_e5m p1_e7m p1_e12m p1_e13m p2_e2wks p2_e2w2w p2_e12m  p3_e2w p3_e5w if datestart_e==""
		tab1  p1_e3wks p1_e5m p1_e7m p1_e12m p1_e13m p2_e2wks p2_e2w2w  p2_e12m  p3_e2w p3_e5w if cclendtime_e==""
		
	// Compute survey start and survey end
		* GENERATE  `x'min: Number of Minutes after  00:00
		* NOTE TO ME:  12 PM midday
		 
		* Survey Start
		 	gen surveystart_e =  datestarth_e*60 +  datestartm_e  
				la var surveystart_e "Survey Start (Minutes after 00:00)"
			
			gen surveystart_b =  datestarth_b*60 +  datestartm_b  
				la var surveystart_b "Survey Start (Minutes after 00:00)"
		
		* Survey End
			gen surveyend_e =  cclendtimeh_e*60 +  cclendtimem_e  
				la var surveyend_e "Survey Start (Minutes after 00:00)"
				
			gen surveyend_b =  timeendh_b*60 +  timeendm_b  
				la var surveyend_b "Survey Start (Minutes after 00:00)"
		 
		* Survey Length
			gen surveylength_b =surveyend_b-surveystart_b
			replace surveylength_b = . if surveylength_b <0
				la var surveylength_b "Baseline Survey Length"
			
			gen surveylength_e =surveyend_e-surveystart_e
			replace surveylength_e = . if surveylength_e <0
				la var surveylength_e "Endline Survey Length"
  		
		* Cap the survey length. The highest value are probably wrong due to resume .
		replace surveylength_e = . if surveylength_e >300
		replace surveylength_b = . if surveylength_b >300
		
		* Game Start
			gen gamestart_b =  gstarttimeh_b*60 +  gstarttimem_b if gstarttimeapm_b == "AM" | (gstarttimeapm_b == "PM" & gstarttimeh_b == 12)
			replace gamestart_b = (gstarttimeh_b+12)*60 +  gstarttimem_b if gstarttimeapm_b == "PM"  & gstarttimeh_b != 12
				la var gamestart_b "Games Start (Minutes after 00:00)"
		
		* Game End
		
		
** BASELINE DEMOGRAPHICS **			
 
	* Age 
 
		gen age_b=ageexact
		replace age_b = 18 if agerange=="15-20" & age_b==.
		replace age_b = 23 if agerange=="21-25" & age_b==.
		replace age_b = 28 if agerange=="26-30" & age_b==.
		replace age_b = 33 if agerange=="31-35" & age_b==.
		replace age_b = 38 if agerange=="36-40" & age_b==. 
		replace age_b = 43 if agerange=="41-45" & age_b==.
		
		replace age_b = 2011 - ageyear_b if ageyear_b == 2000 & age_b==. & p1==1
			la var age_b "Age"

	* Physical Health

		egen health_b = rowtotal(walk_b carry_b brushallday_b)
		replace health_b=health_b-3
			la var health_b "Index of health (difficulty with daily life activities), 0-6, additive bad"
			
		gen health_resc_b = health_b*-1 +6
			la var health_resc_b "Index of health (difficulty with daily life activities), 0-6, additive good"
 
	* Skills training (not in p3)
			
			sum  train1_b train1time_b train1timeunit_b train2_b train2time_b train2timeunit_b trainbiz_b trainbiztime_b trainbiztimeunit_b
			
		* Conversion to months of training		
			foreach x in train1 train2 trainbiz {
				gen `x'_mo_b = `x'time_b if `x'time_b!=. & `x'timeunit_b==3 
				replace  `x'_mo_b = `x'time_b/4 if `x'time_b!=. & `x'timeunit_b==2
				replace `x'_mo_b = `x'time_b*12 if `x'time_b!=. & `x'timeunit_b==4
			}
			
			la var train1_mo_b "Training 1: Months of training"
			la var train2_mo_b "Training 2: Months of training"
			la var trainbiz_mo_b "Training Biz: Months of training"
			
		 
		* Check visually that all survey are coded the right way
			* 1-Carpentry, 2- Masonry, 3- Mechanics, 4- Tailoring, 5- Driving, 6- Computers, 7- Agriculture, 8- Tie Dye, 9- Soap making, 10-Cooking/Baking, 11-Hair-dressing,  12-Plumbing, 13-Electrician, 14-Metal work, 15-Shoe making, 96-Other

			ta train1course_b 
			ta train1course_b, nol
			ta train2course_b 
			ta train2course_b, nol
			ta trainbizcourse_b
			ta trainbizcourse_b, nol
			
		* Clean other categories 
		
			tab1 train1courseoth_b train2courseoth_b  trainbizcourseoth_b
			
			replace train1course_b = 13 if train1courseoth_b=="ELECTRIC WELDING" & train1course_b== .o
			replace train1courseoth_b = "" if train1courseoth_b=="ELECTRIC WELDING"
			
			replace train1course_b = 10 if train1courseoth_b=="Baking bread" & train1course_b== .o
			replace train1courseoth_b = "" if train1courseoth_b=="Baking bread"  
			
			replace train1course_b = 10 if train1courseoth_b=="Calvering work" & train1course_b== .o
			replace train1courseoth_b = "" if train1courseoth_b=="Calvering work"  
			
			replace train1course_b = 3 if train1courseoth_b=="Repair car tyre" & train1course_b== .o
			replace train1courseoth_b = "" if train1courseoth_b=="Repair car tyre"  
			
			replace train1course_b = 14 if train1courseoth_b=="Gold smith"  & train1course_b== .o
			replace train1courseoth_b = "" if train1courseoth_b=="Gold smith"  
			 
			replace train2course_b = 10 if train2courseoth_b  =="ICE CREAM PRODUCTION"
			replace train2courseoth_b = "" if train2courseoth_b  =="ICE CREAM PRODUCTION"
				
		* Check for duplcates or irrelevant training
			replace train2_b =0 if partid == 74572726
			replace train2course_b =. if partid == 74572726
			replace train2courseoth_b ="" if partid == 74572726
			replace train2_mo_b =. if partid == 74572726
			

		
		* Construction total months of training 	
			egen train_mo_b = rowtotal( train1_mo_b train2_mo_b trainbiz_mo_b), mi
			replace train_mo_b = 0 if train_mo_b ==. & (p1==1 ) & (train1_b !=.| train2_b!=. |  trainbiz_b!= .)
			replace train_mo_b = 0 if train_mo_b ==. & (p2==1 ) & (train1_b !=.| train2_b!=. |  trainbiz_b!= .)
				la var train_mo_b "Months of training"
		
			gen train_yr_b = train_mo_b/12
				la var  train_yr_b "Years of training"
			
		* Capp	
			sum train_mo_b, d
			replace train_mo_b=48 if train_mo_b!=. & train_mo_b>48
	
	* Formal education
		* NOTE: ABC-K2 given value 0
		 
		gen school_b = 0 if schoolbasstop_b>=0 & schoolbasstop_b<=3
		replace school_b = schoolbasstop_b-3 if schoolbasstop_b>=4 & schoolbasstop_b<=15
		replace school_b = 12 if schoolbasstop_b==16
		replace school_b = 12 if schoolbasstop_b ==17 & schoolbasuniv_b ==0
		replace school_b = 13 if schoolbasstop_b ==17 & schoolbasuniv_b ==1
		replace school_b = 14 if schoolbasstop_b ==17 & schoolbasuniv_b ==2
		replace school_b = 15 if schoolbasstop_b ==17 & schoolbasuniv_b ==3
		replace school_b = 16 if schoolbasstop_b ==17 & schoolbasuniv_b ==4
		
		replace school_b = 16 if school_b==. & schoolbaslevel_b ==17 & schoolbasuniv_b ==4
		replace school_b = 15 if school_b==. & schoolbaslevel_b ==17 & schoolbasuniv_b ==3
		replace school_b = 14 if school_b==. & schoolbaslevel_b ==17 & schoolbasuniv_b ==2
		replace school_b = 13 if school_b==. & schoolbaslevel_b ==17 & schoolbasuniv_b ==1
		replace school_b = 12 if school_b==. & schoolbaslevel_b==15
		replace school_b = 11 if school_b==. & schoolbaslevel_b==14
		replace school_b = 10 if school_b==. & schoolbaslevel_b==13
		replace school_b = 9 if school_b==. & schoolbaslevel_b==12
		replace school_b = 8 if school_b==. & schoolbaslevel_b==11
		replace school_b = 7 if school_b==. & schoolbaslevel_b==10
		replace school_b = 6 if school_b==. & schoolbaslevel_b==9
		replace school_b = 5 if school_b==. & schoolbaslevel_b==8
		replace school_b = 4 if school_b==. & schoolbaslevel_b==7
		replace school_b = 3 if school_b==. & schoolbaslevel_b==6
		replace school_b = 2 if school_b==. & schoolbaslevel_b==5
		replace school_b = 1 if school_b==. & schoolbaslevel_b==4
			la var school_b "Years of Schooling"
		
			
	 
	* Educational attainment 
	 
		egen educ_b = rowtotal (school_b train_yr_b) if train_mo_b!=.
			la var educ_b "Educational attainment (years, formal and informal)"

	*  Math Text 
 
		gen matheasycorrect_b = (matheasy_b== 13)
			la var matheasycorrect_b "Math: Answered 13 for 10 + 3"
		
		gen addcorrect_b=(mathadd_b==57)
			la var addcorrect_b "Math: Answered 57 for 21 + 36"
		
		gen subcorrect_b=( mathsubtract==7)
			la var subcorrect_b "Math: Answered 7 for 16 - 9"
		
		gen multcorrect_b=(mathmultiply_b==50)
			la var multcorrect_b "Math: Answered 50 for 5 x 10"
		
		gen mult2correct_b=(mathmultiply2_b==77)
			la var mult2correct_b "Math: Answered 77 for 7 x 11"
		
		gen inccorrect_b=(mathincome_b==120)
			la var inccorrect_b "Math: Answered 120 for $10/mo for 12 mo"
		
		gen intcorrect_b=(mathinterest_b==5)
			la var intcorrect_b "Math: Answered 5 for 10% interest/mo on 50 LD after 1 mo"

		egen mathscore_b = rowtotal(addcorrect_b subcorrect_b multcorrect_b mult2correct_b inccorrect_b)
		replace mathscore_b = . if addcorrect_b==.& subcorrect_b==.& multcorrect_b ==.&mult2correct_b==.& inccorrect_b==.
			la var mathscore_b "Math: additive index (5 questions)"	

	// TIME IN MONROVIA
		gen monroviayears_b = monroviatime_b
			replace monroviayears_b = monroviayears_b/365 if monroviatimeunit_b == 1
			replace monroviayears_b = monroviayears_b/12 if monroviatimeunit_b == 3
			replace monroviayears_b = age_b if monrovia_b == 1 & missing(monroviayears_b)
			la var monroviayears_b "Number of years living in Liberia"

			
	// MISCELLANEOUS 
	
		gen spongematress_b = (ownbed_b ==1) if ownbed_b !=.
		gen livewife_b = (mmarriedlive_b==1) if mmarried_b !=.
		gen livepartner_b = (mmarriedlive_b==1 | mgirlfriendlive_b==1) 
		replace livepartner_b =. if mmarried_b ==. & mgirlfriendlive_b==.
			la var livepartner_b "Married or living with a partner"
		gen fightphys4w_dum_b = (fightphys4w_b!=0) if fightphys4w_b!=.
		replace fightphys4w_dum_b = 1 if fights_b != 0 & p1==1 & fightphys4w_dum_b==.
		
		gen muslim_b=0
			replace muslim_b=1 if rel_b==2
			la var muslim_b "Muslim"
			
** EMPLOYMENT **	
 
	// Conversion to hourday
	
		foreach x in shop table buysell pettytrade trade office carload carwash moto carryload guard houseclswp scavenge beg farm drugsell stealing gambling smallbiz contract constr fish goldrubber other {
		
			gen `x'7dhrstot_e =  `x'7ddys_e*`x'7dhrs_e 
			move `x'7dhrstot_e `x'7ddys_e
			
			gen `x'prev7dhrstot_e =  `x'prev7ddys_e*`x'prev7dhrs_e 
			move `x'prev7dhrstot_e `x'prev7ddys_e
			
			gen `x'4whrstot_e =  `x'4wdys_e*`x'4whrs_e
			move `x'4whrstot_e `x'4wdys_e

			gen `x'4whrstot_b =  `x'4wdys_b*`x'4whrs_b
			move `x'4whrstot_b `x'4wdys_b
		}
				
		* Replace missing by 0 (only if question was asked at specific endline)	
			
			foreach x in shop table buysell pettytrade trade office carload carwash moto carryload guard houseclswp scavenge beg farm drugsell stealing gambling smallbiz constr fish goldrubber other {
				replace `x'7dhrstot_e = 0 if `x'7dhrstot_e ==. & (p1_e3wks ==1 | p1_e5m ==1 | p2_e2wks==1 | p2_e2w2w==1 | p1_e7m ==1  | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m ==1 | p2_e13m ==1 | p3_e12m ==1 | p3_e13m ==1)
				replace `x'prev7dhrstot_e = 0 if `x'prev7dhrstot_e ==. &  (p1_e5m ==1 | p2_e2wks==1 | p2_e2w2w==1| p1_e7m ==1  | p1_e12m ==1| p1_e13m ==1| p3_e2w==1 | p3_e5w==1 | p2_e12m ==1 | p2_e13m ==1 | p3_e12m ==1 | p3_e13m ==1)
				replace `x'4whrstot_e  = 0 if `x'4whrstot_e==. & p1_e3wks ==1
				replace `x'4whrstot_b = 0 if `x'4whrstot_b==.
			}	

			la var scavenge4whrstot_b  "Looking for scraps: Number of hrs in past month"
			la var beg4whrstot_b  "Beg: Number of hrs in past month"
			la var drugsell4whrstot_b  "Drug Selling: Number of hrs in past month"
			la var stealing4whrstot_b  "Stealing: Number of hrs in past month"
			la var gambling4whrstot_b  "Gambling: Number of hrs in past month"
			la var goldrubber4whrstot_b "Gold Mining and Rubber Tapping: Number of hrs in past month"
 
	// Incidence 	
		* NOTE * Watch out because at p2_e2wks, p2_e2w2w, p3_e2w, & p3_e5w we asked about the 4w but we only followup for 2w
		
		foreach x in shop table buysell pettytrade trade office carload carwash moto carryload guard houseclswp scavenge beg farm drugsell stealing  contract gambling smallbiz constr fish goldrubber other {
			count if (`x'7ddys_e == 0 & `x'prev7ddys_e ==0) & `x'4w_e ==1 & (p2_e2wks==1 | p2_e2w2w==1 | p3_e2w==1 | p3_e5w==1)
		}
		* Baseline p1 p2 p3 
		* Endline all 
	  
		foreach x in shop table buysell pettytrade trade office carload carwash moto carryload guard houseclswp scavenge beg farm drugsell stealing  contract gambling smallbiz constr fish goldrubber other {
			gen `x'incidence_e = `x'4w_e if  p2_e2wks==1 | p2_e2w2w==1 | p1_e3wks ==1 | p3_e2w==1 | p3_e5w==1
			replace `x'incidence_e = `x'2w_e if p1_e5m ==1 | p1_e7m==1 | p1_e12m==1 | p1_e13m==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1

			gen `x'incidence_b = `x'4w_b
			replace `x'incidence_b = 0 if `x'incidence_b ==. | `x'incidence_b ==.d
		}	
 
			la var shopincidence_e "Had a Shop"
			la var tableincidence_e "Had a table at the market"
			la var buysellincidence_e "Did Buying and Selling around"
			la var pettytradeincidence_e "Did other petty trade"
			la var tradeincidence_e "Did Vocation"
			la var officeincidence_e "Did office work"
			la var carloadincidence_e   "Did Carloading"
			la var carwashincidence_e  "Did Car washing"
			la var motoincidence_e "Did Peim peim driving"
			la var carryloadincidence_e "Carried load for money"
			la var guardincidence_e "Did Watchman job"
			la var houseclswpincidence_e "Did brusshing clean cool house boy"
			la var scavengeincidence_e "Looked for scraps"
			la var begincidence_e "Begged"
			la var farmincidence_e "Farmed"
			la var drugsellincidence_e "Sold drugs"
			la var stealingincidence_e "Stole"
			la var gamblingincidence_e "Gambled"
			la var smallbizincidence_e "Had a small business (video or barber or shoeshine)"			
			la var constrincidence_e "Did construction work"
			la var fishincidence_e "Did fishing"
			la var goldrubberincidence_e "Gold and rubber tapping"
			la var contractincidence_e "Did Contract Work"
			la var otherincidence_e "Other"
			
			la var shopincidence_b "Had a Shop"
			la var tableincidence_b "Had a table at the market"
			la var buysellincidence_b "Did Buying and Selling around"
			la var pettytradeincidence_b "Did other petty trade"
			la var tradeincidence_b "Did Vocation"
			la var officeincidence_b "Did office work"
			la var carloadincidence_b   "Did Carloading"
			la var carwashincidence_b  "Did Car washing"
			la var motoincidence_b "Did Peim peim driving"
			la var carryloadincidence_b "Carried load for money"
			la var guardincidence_b "Did Watchman job"
			la var houseclswpincidence_b "Did brusshing clean cool house boy"
			la var scavengeincidence_b "Looked for scraps"
			la var begincidence_b "Begged"
			la var farmincidence_b "Farmed"
			la var drugsellincidence_b "Sold drugs"
			la var stealingincidence_b "Stole"
			la var gamblingincidence_b "Gambled"
			la var smallbizincidence_b "Had a small business (video or barber or shoeshine)"			
			la var constrincidence_b "Did construction work"
			la var fishincidence_b "Did fishing"
			la var goldrubberincidence_b "Gold and rubber tapping"
			la var contractincidence_b "Did Contract Work"
			la var otherincidence_b "Other"
	 
		 * Categorisation 
			* Baseline p1 p2 p3 
			* Endline all 
			
			foreach p in b e {
		  
				gen illicitdum_`p' = (goldrubberincidence_`p'==1 |  drugsellincidence_`p'==1 | stealingincidence_`p'==1)
				replace illicitdum_`p' = . if goldrubberincidence_`p'==. & drugsellincidence_`p'==. &  stealingincidence_`p'==.
					la var illicitdum_`p' "Engaged in illicit activities"

				gen formaldum_`p' =(tradeincidence_`p' ==1 |  officeincidence_`p'==1 |  guardincidence_`p' ==1 )
				replace formaldum_`p' = . if tradeincidence_`p' ==. &  officeincidence_`p'==. &  guardincidence_`p' ==.
					la var formaldum_`p' "Engaged in formal/regular work"

				gen informaldum_`p' = (contractincidence_`p'==1 | farmincidence_`p' ==1 | shopincidence_`p'==1 |  tableincidence_`p'==1 | buysellincidence_`p'==1 | pettytradeincidence_`p'==1 |  carloadincidence_`p'==1 | carwashincidence_`p'==1 | motoincidence_`p'==1 | carryloadincidence_`p' ==1 | houseclswpincidence_`p'==1 | scavengeincidence_`p' ==1 | begincidence_`p' ==1 | gamblingincidence_`p' ==1 | smallbizincidence_`p' ==1 | constrincidence_`p'==1 |  fishincidence_`p'  ==1)
				replace informaldum_`p' = . if contractincidence_`p'==. &  farmincidence_`p' ==. &  shopincidence_`p'==. &   tableincidence_`p'==. &  buysellincidence_`p'==. &  pettytradeincidence_`p'==. &  carloadincidence_`p'==. &  carwashincidence_`p'==. &  motoincidence_`p'==. & carryloadincidence_`p' ==. &  houseclswpincidence_`p'==. &  scavengeincidence_`p' ==. &  begincidence_`p' ==. &  gamblingincidence_`p' ==. &  smallbizincidence_`p' ==. &  constrincidence_`p'==. &   fishincidence_`p'  ==.
					la var informaldum_`p' "Engaged in informal/self employment/petty labor" 

				gen otherdum_`p' =(otherincidence_`p'==1)
				replace otherdum_`p' =. if otherincidence_`p'==.
					la var otherdum_`p' "Engaged in other activities"
			}
 
 
	// Sum across activities 
		   
		* Baseline p1 p2 p3
			egen hour4w_b = rowtotal (contract4whrstot_b shop4whrstot_b table4whrstot_b buysell4whrstot_b pettytrade4whrstot_b trade4whrstot_b office4whrstot_b carload4whrstot_b carwash4whrstot_b moto4whrstot_b carryload4whrstot_b guard4whrstot_b houseclswp4whrstot_b scavenge4whrstot_b beg4whrstot_b farm4whrstot_b drugsell4whrstot_b stealing4whrstot_b gambling4whrstot_b smallbiz4whrstot_b constr4whrstot_b fish4whrstot_b goldrubber4whrstot_b other4whrstot_b    ), missing
				replace hour4w_b = 0 if  hour4w_b ==.
				la var hour4w_b "Empl: Hours worked in past month"
	 
		* Endline 2w 2w 3w 5m 7m 12m
			egen hour7d_e = rowtotal (contract7dhrstot_e shop7dhrstot_e table7dhrstot_e buysell7dhrstot_e pettytrade7dhrstot_e trade7dhrstot_e office7dhrstot_e carload7dhrstot_e carwash7dhrstot_e moto7dhrstot_e carryload7dhrstot_e guard7dhrstot_e houseclswp7dhrstot_e scavenge7dhrstot_e beg7dhrstot_e farm7dhrstot_e drugsell7dhrstot_e stealing7dhrstot_e gambling7dhrstot_e smallbiz7dhrstot_e constr7dhrstot_e fish7dhrstot_e goldrubber7dhrstot_e other7dhrstot_e ), missing
				replace hour7d_e = 0 if hour7d_e ==. & (p1_e3wks ==1 | p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1 | p1_e7m==1 | p1_e12m==1 | p1_e13m==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m ==1 | p2_e13m ==1 | p3_e12m ==1 | p3_e13m ==1)
				la var hour7d_e "Empl: Hours worked in past 7d"
			
				* Cap hours in 7d to 126 = 7*18
					replace hour7d_e = 126 if hour7d_e>126 & hour7d_e !=.
				
			* all but p1_e3wks	
			egen hourprev7d_e = rowtotal (contractprev7dhrstot_e shopprev7dhrstot_e tableprev7dhrstot_e buysellprev7dhrstot_e pettytradeprev7dhrstot_e tradeprev7dhrstot_e officeprev7dhrstot_e carloadprev7dhrstot_e carwashprev7dhrstot_e motoprev7dhrstot_e carryloadprev7dhrstot_e guardprev7dhrstot_e houseclswpprev7dhrstot_e scavengeprev7dhrstot_e begprev7dhrstot_e farmprev7dhrstot_e drugsellprev7dhrstot_e stealingprev7dhrstot_e gamblingprev7dhrstot_e smallbizprev7dhrstot_e constrprev7dhrstot_e fishprev7dhrstot_e goldrubberprev7dhrstot_e otherprev7dhrstot_e ), missing
				replace hourprev7d_e = 0 if  hourprev7d_e ==.& (p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1 | p1_e7m==1 | p1_e12m==1 | p1_e13m==1| p3_e2w==1 | p3_e5w==1 | p2_e12m ==1 | p2_e13m ==1 | p3_e12m ==1 | p3_e13m ==1)
				la var hourprev7d_e "Empl: Hours worked in past prev 7d"
			
				* Cap hours in 7d to 126 = 7*18	
					replace hourprev7d_e = 126 if hourprev7d_e>126 & hourprev7d_e !=.
			
			* all but p1_e3wks	
			egen houravg7d_e = rowmean (hour7d_e hourprev7d_e) if (p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1| p1_e7m==1 | p1_e12m==1 | p1_e13m==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m ==1 | p2_e13m ==1 | p3_e12m ==1 | p3_e13m ==1)
				replace houravg7d_e = hour7d_e if p1_e3wks
 				la var houravg7d_e "Empl: Hours worked in past prev 7d (Avg)"

			* for p1_e3wks only	
			egen hour4w_e = rowtotal (contract4whrstot_e shop4whrstot_e table4whrstot_e buysell4whrstot_e pettytrade4whrstot_e trade4whrstot_e office4whrstot_e carload4whrstot_e carwash4whrstot_e moto4whrstot_e carryload4whrstot_e guard4whrstot_e houseclswp4whrstot_e scavenge4whrstot_e beg4whrstot_e farm4whrstot_e drugsell4whrstot_e stealing4whrstot_e gambling4whrstot_e smallbiz4whrstot_e constr4whrstot_e fish4whrstot_e goldrubber4whrstot_e other4whrstot_e), missing
				replace hour4w_e = 0 if  hour4w_e ==. & (p1_e3wks ==1 )
				la var hour4w_e "Empl: Hours worked in past month"
  
		* Categorisation Endline 2w 2w 3w 5m 7m 12m 13m
			egen illicit7dhrstot_e = rowtotal(goldrubber7dhrstot_e drugsell7dhrstot_e  stealing7dhrstot_e), mi
			replace illicit7dhrstot_e = . if illicitdum_e==.
				la var illicit7dhrstot_e "Hours worked in illicit activities in past 7d"
				
			egen illicit7dhrsavg_e = rowmean(goldrubber7dhrstot_e drugsell7dhrstot_e  stealing7dhrstot_e)
			replace illicit7dhrsavg_e = 0 if illicitdum_e==.
				la var illicit7dhrsavg_e "Hours worked in illicit activities in past 7d (Avg)"
				
			
				
			egen formal7dhrstot_e =rowtotal(trade7dhrstot_e  office7dhrstot_e  guard7dhrstot_e), mi
			replace formal7dhrstot_e = . if formaldum_e==.	
				la var formal7dhrstot_e "Hours worked in formal/regular work in past 7d"
				
			egen formal7dhrsavg_e =rowmean(trade7dhrstot_e  office7dhrstot_e  guard7dhrstot_e)
			replace formal7dhrsavg_e = 0 if formaldum_e==.	
				la var formal7dhrsavg_e "Hours worked in formal/regular work in past 7d (Avg)"
				
			

			egen informal7dhrstot_e = rowtotal(contract7dhrstot_e farm7dhrstot_e shop7dhrstot_e table7dhrstot_e  buysell7dhrstot_e  pettytrade7dhrstot_e carload7dhrstot_e  carwash7dhrstot_e  moto7dhrstot_e  carryload7dhrstot_e   houseclswp7dhrstot_e  scavenge7dhrstot_e   beg7dhrstot_e   gambling7dhrstot_e   smallbiz7dhrstot_e   constr7dhrstot_e fish7dhrstot_e ), mi
			replace informal7dhrstot_e = . if informaldum_e==.		
				la var informal7dhrstot_e "Hours worked in informal/self employment/petty labor in past 7d"
				
			egen informal7dhrsavg_e = rowmean(contract7dhrstot_e farm7dhrstot_e shop7dhrstot_e table7dhrstot_e  buysell7dhrstot_e  pettytrade7dhrstot_e carload7dhrstot_e  carwash7dhrstot_e  moto7dhrstot_e  carryload7dhrstot_e   houseclswp7dhrstot_e  scavenge7dhrstot_e   beg7dhrstot_e   gambling7dhrstot_e   smallbiz7dhrstot_e   constr7dhrstot_e fish7dhrstot_e )
			replace informal7dhrsavg_e = 0 if informaldum_e==.		
				la var informal7dhrsavg_e "Hours worked in informal/self employment/petty labor in past 7d (Avg)"
				
			
			egen others7dhrstot_e =rowtotal(other7dhrstot_e), mi
			replace others7dhrstot_e = . if otherdum_e==.
				la var others7dhrstot_e "Hours worked in other activities in past 7d"
		

		* Categorisation Baseline 
			egen illicit4whrstot_b = rowtotal(goldrubber4whrstot_b drugsell4whrstot_b  stealing4whrstot_b), mi
			replace illicit4whrstot_b = . if illicitdum_b==.
				la var illicit4whrstot_b "illicit activities (Hrs 1m)"
				
			egen illicit4whrsavg_b = rowmean(goldrubber4whrs_b drugsell4whrstot_b  stealing4whrstot_b)
			replace illicit4whrsavg_b = . if illicitdum_b==.
				la var illicit4whrsavg_b "illicit activities (Hrs 1m)"

			egen formal4whrstot_b =rowtotal(trade4whrstot_b  office4whrstot_b  guard4whrstot_b), mi
			replace formal4whrstot_b = . if formaldum_b==.	
				la var formal4whrstot_b "formal/regular work (Hrs 1m)"
				
			egen formal4whrsavg_b =rowmean(trade4whrstot_b  office4whrstot_b  guard4whrstot_b)
			replace formal4whrsavg_b = . if formaldum_b==.	
				la var formal4whrsavg_b "formal/regular work (Hrs 1m)"

			egen informal4whrstot_b = rowtotal(contract4whrstot_b farm4whrstot_b shop4whrstot_b table4whrstot_b  buysell4whrstot_b  pettytrade4whrstot_b carload4whrstot_b  carwash4whrstot_b  moto4whrstot_b  carryload4whrstot_b   houseclswp4whrstot_b  scavenge4whrstot_b   beg4whrstot_b   gambling4whrstot_b   smallbiz4whrstot_b   constr4whrstot_b fish4whrstot_b ), mi
			replace informal4whrstot_b = . if informaldum_b==.		
				la var informal4whrstot_b "informal/self employment/petty labor  (Hrs 1m)" 
				
			egen informal4whrsavg_b = rowmean(contract4whrstot_b farm4whrstot_b shop4whrstot_b table4whrstot_b  buysell4whrstot_b  pettytrade4whrstot_b carload4whrstot_b  carwash4whrstot_b  moto4whrstot_b  carryload4whrstot_b   houseclswp4whrstot_b  scavenge4whrstot_b   beg4whrstot_b   gambling4whrstot_b   smallbiz4whrstot_b   constr4whrstot_b fish4whrstot_b )
			replace informal4whrsavg_b = . if informaldum_b==.		
				la var informal4whrsavg_b "informal/self employment/petty labor  (Hrs 1m)" 

			egen others4whrstot_b =rowtotal(other4whrstot_b), mi
			replace others4whrstot_b = . if otherdum_b==.
				la var others4whrstot_b "other activities  (Hrs 1m)"
			
 
** EARNINGS **		
 
	// Income -- Aggregated Measures
	
		* Variables  
			sum cash7dusd_e cashprev7dusd_e cash4wusd_e
			sum cash4wusd_b cash7dusd_b 
 
		* 7d avg
			egen cashavg7d_e = rowmean (cash7dusd_e cashprev7dusd_e) if cash7dusd_e !=. & cashprev7dusd_e !=.
				la var cashavg7d_e "Inc: Cash 7d Avg (total) (USD)"
		
	// Income -- Disaggregated (Eco Activity table, sum across activities)	
		 

		* Baseline 
	
			* for p1 and p2 we have cash 4w. 
			egen cashsum4w_b = rowtotal (contract4wcashusd_b shop4wcashusd_b table4wcashusd_b buysell4wcashusd_b pettytrade4wcashusd_b trade4wcashusd_b office4wcashusd_b carload4wcashusd_b carwash4wcashusd_b moto4wcashusd_b carryload4wcashusd_b guard4wcashusd_b houseclswp4wcashusd_b scavenge4wcashusd_b beg4wcashusd_b farm4wcashusd_b drugsell4wcashusd_b stealing4wcashusd_b gambling4wcashusd_b smallbiz4wcashusd_b constr4wcashusd_b fish4wcashusd_b goldrubber4wcashusd_b other4wcashusd_b), missing
			replace cashsum4w_b = 0 if cashsum4w_b ==.
				la var cashsum4w_b "Cash 4w (sum from EA Table) (USD)"
			 
			* for p3, we have profit 4w
			egen cashprofit4w_b = rowtotal (shop4wprofusd_b table4wprofusd_b buysell4wprofusd_b pettytrade4wprofusd_b trade4wprofusd_b office4wprofusd_b carload4wprofusd_b carwash4wprofusd_b moto4wprofusd_b carryload4wprofusd_b guard4wprofusd_b houseclswp4wprofusd_b scavenge4wprofusd_b beg4wprofusd_b farm4wprofusd_b drugsell4wprofusd_b stealing4wprofusd_b contract4wprofusd_b gambling4wprofusd_b smallbiz4wprofusd_b constr4wprofusd_b fish4wprofusd_b goldrubber4wprofusd_b), mi
			replace cashprofit4w_b = 0 if cashprofit4w_b ==.
				la var cashprofit4w_b "Profit 4w (sum from EA Table) (USD)"

			* create merged variable for baseline control
			gen cashsumprofit4w_b = cashsum4w_b
				replace cashsumprofit4w_b = cashprofit4w_b if p3 == 1
				la var cashsumprofit4w_b "Combination of cashsum4w_b (for P1 and P2) and cashprofit4w_b (for P3) (USD)"
 
		* Endline 
			 
			egen cashsum4w_e = rowtotal (contract4wcashusd_e shop4wcashusd_e table4wcashusd_e buysell4wcashusd_e pettytrade4wcashusd_e trade4wcashusd_e office4wcashusd_e carload4wcashusd_e carwash4wcashusd_e moto4wcashusd_e carryload4wcashusd_e guard4wcashusd_e houseclswp4wcashusd_e scavenge4wcashusd_e beg4wcashusd_e farm4wcashusd_e drugsell4wcashusd_e  stealing4wcashusd_e gambling4wcashusd_e smallbiz4wcashusd_e constr4wcashusd_e fish4wcashusd_e goldrubber4wcashusd_e other4wcashusd_e   ), missing
			replace cashsum4w_e = 0 if cashsum4w_e ==. & p1_e3wks==1
				la var cashsum4w_e "Cash 4w (sum from EA Table) (USD)"
	 
			egen cashsum7d_e = rowtotal ( contract7dcashusd_e  stealing7dcashusd_e gambling7dcashusd_e smallbiz7dcashusd_e constr7dcashusd_e fish7dcashusd_e goldrubber7dcashusd_e other7dcashusd_e   drugsell7dcashusd_e farm7dcashusd_e beg7dcashusd_e scavenge7dcashusd_e houseclswp7dcashusd_e guard7dcashusd_e carryload7dcashusd_e moto7dcashusd_e carwash7dcashusd_e carload7dcashusd_e office7dcashusd_e trade7dcashusd_e pettytrade7dcashusd_e buysell7dcashusd_e table7dcashusd_e shop7dcashusd_e ), missing
			replace cashsum7d_e = 0 if cashsum7d_e ==. & (p1_e3wks==1 | p1_e5m==1 |  p2_e2wks ==1 | p2_e2w2w ==1| p1_e7m==1 | p1_e12m==1  | p1_e13m==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m ==1 | p2_e13m ==1 | p3_e12m ==1 | p3_e13m ==1)
				la var cashsum7d_e "Cash 7d (sum from EA Table) (USD)"
		
			egen cashsumprev7d_e = rowtotal (contractprev7dcashusd_e shopprev7dcashusd_e tableprev7dcashusd_e buysellprev7dcashusd_e pettytradeprev7dcashusd_e tradeprev7dcashusd_e officeprev7dcashusd_e carloadprev7dcashusd_e carwashprev7dcashusd_e motoprev7dcashusd_e carryloadprev7dcashusd_e guardprev7dcashusd_e houseclswpprev7dcashusd_e scavengeprev7dcashusd_e begprev7dcashusd_e farmprev7dcashusd_e drugsellprev7dcashusd_e   stealingprev7dcashusd_e gamblingprev7dcashusd_e smallbizprev7dcashusd_e constrprev7dcashusd_e fishprev7dcashusd_e goldrubberprev7dcashusd_e otherprev7dcashusd_e  ), missing
			replace cashsumprev7d_e = 0 if cashsumprev7d_e==. & (p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1 | p1_e7m==1 | p1_e12m==1 | p1_e13m==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1)
				la var cashsumprev7d_e "Cash prev 7d (sum from EA Table) (USD)"
		 
			egen profitsum7d_e = rowtotal (contract7dprofusd_e  stealing7dprofusd_e gambling7dprofusd_e smallbiz7dprofusd_e constr7dprofusd_e fish7dprofusd_e goldrubber7dprofusd_e other7dprofusd_e   drugsell7dprofusd_e farm7dprofusd_e beg7dprofusd_e scavenge7dprofusd_e houseclswp7dprofusd_e guard7dprofusd_e carryload7dprofusd_e moto7dprofusd_e carwash7dprofusd_e carload7dprofusd_e office7dprofusd_e trade7dprofusd_e pettytrade7dprofusd_e buysell7dprofusd_e table7dprofusd_e shop7dprofusd_e ), missing
			replace profitsum7d_e = 0 if profitsum7d_e==. & (p1_e3wks==1 | p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1 | p1_e7m==1 | p1_e12m==1 | p1_e13m==1| p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1)
				la var profitsum7d_e "Profit 7d (sum from EA Table) (USD)"
			
			egen profitsumprev7d_e = rowtotal (contractprev7dprofusd_e shopprev7dprofusd_e tableprev7dprofusd_e buysellprev7dprofusd_e pettytradeprev7dprofusd_e tradeprev7dprofusd_e officeprev7dprofusd_e carloadprev7dprofusd_e carwashprev7dprofusd_e motoprev7dprofusd_e carryloadprev7dprofusd_e guardprev7dprofusd_e houseclswpprev7dprofusd_e scavengeprev7dprofusd_e begprev7dprofusd_e farmprev7dprofusd_e drugsellprev7dprofusd_e   stealingprev7dprofusd_e gamblingprev7dprofusd_e smallbizprev7dprofusd_e constrprev7dprofusd_e fishprev7dprofusd_e goldrubberprev7dprofusd_e otherprev7dprofusd_e  ), missing
			replace profitsumprev7d_e = 0 if profitsumprev7d==. & (p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1 | p1_e7m==1 | p1_e12m==1 | p1_e13m==1| p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1)
				la var profitsumprev7d_e "Profit prev 7d (sum from EA Table) (USD)"
		
			egen cashsumavg7d_e = rowmean (cashsumprev7d_e cashsum7d_e) if (p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1 | p1_e7m==1| p1_e12m==1 | p1_e13m==1| p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1)
				la var cashsumavg7d "Cash 7d Avg (sum from EA Table) (USD)"

			egen profitsumavg7d_e = rowmean (profitsumprev7d_e profitsum7d_e) if (p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1 | p1_e7m==1 | p1_e12m==1 | p1_e13m==1| p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1)
				replace profitsumavg7d_e = profitsum7d_e if p1_e3wks
				la var profitsumavg7d_e "Profit 7d Avg (sum from EA Table) (USD)"
 	
	// PROFITABILITY
	
		gen hourlywage7d_e = profitsum7d_e / hour7d_e
			la var hourlywage7d_e  "Hourly Wage"

	// LAGGED VARIABLES 
		 
		gen houravg7d_b = hour4w_b/4
		gen hour7d_b = hour4w_b/4
		
		gen illicit7dhrstot_b = illicit4whrstot_b/4
		gen formal7dhrstot_b = formal4whrstot_b/4
		gen informal7dhrstot_b = informal4whrstot_b/4
		
		gen illicit7dhrsavg_b = illicit4whrsavg_b/4
		gen formal7dhrsavg_b = formal4whrsavg_b/4
		gen informal7dhrsavg_b = informal4whrsavg_b/4
		
		gen profitsumavg7d_b = cashsumprofit4w_b/4
		gen profitsumprev7d_b = cashsumprofit4w_b/4
		gen profitsum7d_b = cashsumprofit4w_b/4
		
		/* Cap hours */
		foreach x in houravg7d_b hour7d_b illicit7dhrstot_b formal7dhrstot_b informal7dhrstot_b profitsumavg7d_b profitsumprev7d_b profitsum7d_b {
			qui sum `x', d
			qui replace `x' = r(p99) if `x'>r(p99) & !missing(`x')
		}
		/* Some weekly totals are above 24 hours a day, switch to 14 hours a day */
		qui replace houravg7d_b = 14*7 if houravg7d_b>14*7 & !missing(houravg7d_b)
	 
	// CAP PROFITS
	
		foreach x in  b {
			qui sum cashprofit4w_`x', d
			gen cashprofit4wp99_`x' = cond(cashprofit4w_`x'>r(p99), r(p99), cashprofit4w_`x') if cashprofit4w_`x'!=.
			
		}
		qui sum cashsumprofit4w_b if round == 1, d
			gen cashsumprofit4wp99_b = cond(cashsumprofit4w_b>r(p99),r(p99),cashsumprofit4w_b) if !missing(cashsumprofit4w_b)
			la var cashsumprofit4wp99_b "Combination of cashsum4w_b (for P1 and P2) and cashprofit4w_b (for P3) (USD)"
		foreach x in profitsum  { 
			qui sum `x'7d_e, d
			gen `x'p997d_e = cond(`x'7d_e>r(p99), r(p99), `x'7d_e)  if `x'7d_e!=. 
			
			qui sum `x'prev7d_e, d
			gen `x'p99prev7d_e = cond(`x'prev7d_e>r(p99), r(p99), `x'prev7d_e)  if `x'prev7d_e!=. 
			
			qui sum `x'7d_b, d
			gen `x'p997d_b = cond(`x'7d_b>r(p99), r(p99), `x'7d_b)  if `x'7d_b!=. 
			
			qui sum `x'prev7d_b, d
			gen `x'p99prev7d_b = cond(`x'prev7d_b>r(p99), r(p99), `x'prev7d_b)  if `x'prev7d_b!=. 
		}	
	
		egen profitsump99avg7d_e = rowmean ( profitsump997d_e profitsump99prev7d_e) if (p1_e7m==1 | p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1 | p1_e12m==1 | p1_e13m==1| p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1)
		egen profitsump99avg7d_b = rowmean ( profitsump997d_b profitsump99prev7d_b)
		
		drop profitsump99avg7d_e profitsump997d_e  profitsump99prev7d_e
	
		foreach x in profitsum  { 
			qui sum `x'7d_e, d
			gen `x'p997d_e = cond(`x'7d_e>r(p99), r(p99), `x'7d_e)  if `x'7d_e!=. 
			
			qui sum `x'prev7d_e, d
			gen `x'p99prev7d_e = cond(`x'prev7d_e>r(p99), r(p99), `x'prev7d_e)  if `x'prev7d_e!=. 

		}	

		egen profitsump99avg7d_e = rowmean ( profitsump997d_e profitsump99prev7d_e) if (p1_e13m==1 | p1_e12m ==1 | p1_e7m==1 | p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1 | p1_e3wks==1| p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1)
			la var profitsump99avg7d_e "Profit 7d Avg (sum from EA Table) (USD) (capped 99th)"
			
	
** CONSUMPTION **

	* Variable 
		summ foodckshp_e foodckshprice3dx_e foodckshprice3dxcost_e foodckshpfufu3dx_e foodckshpfufu3dxcost_e foodckshpdumboy3dx_e foodckshpdumboy3dxcost_e foodckshpgb3dx_e foodckshpgb3dxcost_e foodckshpoth3d_e foodckshpoth3dspecify_e foodckshpoth3dcost_e 
		summ foodhvyoth3d_e foodhvyoth3dx_e foodhvyoth13d_e foodhvyoth13dcost_e foodhvyoth23d_e foodhvyoth23dcost_e foodhvyoth33d_e foodhvyoth33dcost_e foodhvyoth43d_e foodhvyoth43dcost_e
		summ foodbiscuits3d_e foodcandy3d_e foodpeanuts3d_e foodchips3d_e fooddonuts3d_e foodkala3d_e foodpolo3d_e foodplantain3d_e foodegg3d_e foodcassava3d_e foodpotato3d_e foodeddoes3d_e foodfish3d_e foodchicken3d_e foodmeat3d_e foodswtmeat3d_e foodpigtail3d_e 
	 
	* Sub indices 
		destring foodckshpfufu3dx_e, force replace
	 
		foreach x in phonecharge7dx foodckshprice3dx foodckshpfufu3dx foodckshpdumboy3dx foodckshpgb3dx phonecharge2wx prostitution2wx videoclub2wx cigarette2wx prostitution7dx videoclub7dx cigarette7dx {
			gen `x'ld_e = `x'_e *`x'cost_e 
			move  `x'ld_e  `x'_e
		}
		
		foreach x in  clothes4wamt clothes2wamt shoes2wamt jewelry2wamt cellcredit2wamt cosmetics2wamt gamble2wamt schlfeeself2w med2wamt durbikeetc2w /// 
		durcutlassetc2w durmattressetc2w durelectronics2w durfurniture2w durlights2w durland2w shoes4wamt jewelry4wamt cellcredit7damt cosmetics4wamt med4wamt gamble7damt schlfeeself6m schlfeeself4w schlfeeself3m{
			gen `x'ld_e = `x'_e if `x'unit_e==1
			replace `x'ld_e = `x'_e*70 if `x'unit_e==2
			move `x'ld_e  `x'_e
		}	
		 
	* P1_e3ks, recall period are different, we populate the p2 variables by converting them to a 2w recall period.

		replace  clothes2wamtld_e =  clothes4wamtld_e/2 if p1_e3wks==1
		replace  shoes2wamtld_e =  shoes4wamtld_e/2 if p1_e3wks==1
		replace  jewelry2wamtld_e =  jewelry4wamtld_e/2 if p1_e3wks==1
		replace  cosmetics2wamtld_e =  cosmetics4wamtld_e/2 if p1_e3wks==1
		replace  med2wamtld_e =  med4wamtld_e/2 if p1_e3wks==1
		replace  schlfeeself2wld_e =  schlfeeself4wld_e/2 if p1_e3wks==1
		replace  schlfeeself2wld_e = schlfeeself6mld_e/13.04 if p1_e12m==1 | p2_e12m==1 | p3_e12m==1 
		
		replace  cellcredit2wamtld_e =  cellcredit7damtld_e*2 if p1_e3wks==1
		replace  phonecharge2wxcost_e =  phonecharge7dxcost_e*2 if p1_e3wks==1
		replace  transport2wtotcost_e =  transport7dtotcost_e*2 if p1_e3wks==1
		replace  prostitution2wxcost_e =  prostitution7dxcost_e*2 if p1_e3wks==1
		replace  videoclub2wxcost_e =  videoclub7dxcost_e*2 if p1_e3wks==1
		replace  cigarette2wxcost_e =  cigarette7dxcost_e*2 if p1_e3wks==1
		replace  gamble2wamtld_e =  gamble7damtld_e*2 if p1_e3wks==1
		   
	* Clean high values
		foreach x in prostitution2wx_e prostitution2wxld_e cigarette2wx_e cigarette2wxld_e gamble2wdys_e gamble2wamtld_e {
			qui sum `x', d
			qui replace `x' = cond(`x'>r(p99),r(p99),`x') if `x' != .
		}
	
	* Set spending to zero if never did the activity 
	replace prostitution2wxld_e = 0 if prostitution2wxld_e==. & prostitution2wx_e == 0
	replace cigarette2wxld_e = 0 if cigarette2wxld_e==. & cigarette2wx_e == 0
	replace gamble2wamtld_e = 0 if gamble2wamtld_e==. & gamble2wdys_e == 0
	
	* Generate dummies
	gen prostitution2w_dum_e = prostitution2wx_e!= 0 if !missing(prostitution2wx_e)
		la var prostitution2w_dum_e "Has been to prostitute in last 2 weeks"
	gen cigarette2w_dum_e = cigarette2wx_e>= 14 if !missing(cigarette2wx_e)
		la var cigarette2w_dum_e "Has smoked 14 cigarette in last 2 weeks"
	gen gamble2w_dum_e = prostitution2wx_e!= 0 if !missing(gamble2wdys_e)
		la var gamble2w_dum_e "Has gambled in last 2 weeks"

		
	* Sub Indices 
	
		sum foodckshprice3dxld_e foodckshpfufu3dxld_e foodckshpdumboy3dxld_e foodckshpgb3dxld_e  foodckshpoth3dcost_e foodhvyoth13dcost_e foodhvyoth23dcost_e foodhvyoth33dcost_e foodhvyoth43dcost_e foodbiscuits3d_e foodcandy3d_e foodpeanuts3d_e foodchips3d_e fooddonuts3d_e foodkala3d_e foodpolo3d_e foodplantain3d_e foodegg3d_e foodcassava3d_e foodpotato3d_e foodeddoes3d_e foodfish3d_e foodchicken3d_e foodmeat3d_e foodswtmeat3d_e foodpigtail3d_e  
	
		egen csfood3d_e = rowtotal (foodckshprice3dxld_e foodckshpfufu3dxld_e foodckshpdumboy3dxld_e foodckshpgb3dxld_e  foodckshpoth3dcost_e /// 
			foodhvyoth13dcost_e foodhvyoth23dcost_e foodhvyoth33dcost_e foodhvyoth43dcost_e foodbiscuits3d_e foodcandy3d_e foodpeanuts3d_e foodchips3d_e /// 
			fooddonuts3d_e foodkala3d_e foodpolo3d_e foodplantain3d_e foodegg3d_e foodcassava3d_e foodpotato3d_e foodeddoes3d_e foodfish3d_e /// 
			foodchicken3d_e foodmeat3d_e foodswtmeat3d_e foodpigtail3d_e) if p2_e2wks==1 | p2_e2w2w==1 | p1_e5m ==1 | p1_e3wks ==1 | p1_e7m ==1 | p1_e12m ==1| p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1, m
			la var csfood3d_e "Cons: Food (LD)"

		egen csnonfood2w_e = rowtotal(phonecharge2wxld_e payphone2w_e transport2wtotcost_e clothes2wamtld_e shoes2wamtld_e jewelry2wamtld_e cellcredit2wamtld_e  /// 
				cosmetics2wamtld_e prostitution2wxld_e videoclub2wxld_e cigarette2wxld_e gamble2wamtld_e)  if p2_e2wks==1 | p2_e2w2w==1 | p1_e5m ==1 | p1_e3wks==1 | p1_e7m ==1 | p1_e12m ==1| p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1, m
			la var csnonfood2w_e "Cons: Non Food (LD)"
			
		egen cshealthedu2w_e = rowtotal (med2wamtld_e schlfeeself2wld_e) if  p1_e3wks ==1 | p2_e2wks==1 | p2_e2w2w==1  | p1_e5m ==1 | p1_e7m ==1 | p1_e12m ==1|  p2_e12m==1 | p3_e12m==1, m
			la var cshealthedu2w_e "Cons: Health Education (LD)"
	 
		egen csdurable2w_e = rowtotal (durbikeetc2wld_e durcutlassetc2wld_e durmattressetc2wld_e durelectronics2wld_e durfurniture2wld_e durlights2wld_e durland2wld_e) if p2_e2wks==1 | p2_e2w2w==1   | p1_e7m ==1 | p1_e12m ==1| p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1, m
			la var csdurable2w_e "Cons: Durable (LD)"
		
		egen csimpulse2w_e = rowtotal( prostitution2wxld_e videoclub2wxld_e cigarette2wxld_e gamble2wamtld_e)  if p2_e2wks==1 | p2_e2w2w==1 | p1_e5m ==1 | p1_e3wks==1 | p1_e7m ==1 | p1_e12m ==1| p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1, m
			la var csimpulse2w_e "Cons: Impulse spending (LD)" 
		
	* Indice
		gen temp = csfood3d_e*4
		egen cstot2w_e = rowtotal (temp csnonfood2w_e cshealthedu2w_e csdurable2w_e csimpulse2w_e), missing
			la var cstot2w_e  "Cons: Total (LD)"
		drop temp 
		
	* Convert to USD 
		
		foreach x in  csfood3d csnonfood2w cshealthedu2w csdurable2w cstot2w  {			
			gen `x'usd_e = `x'_e / 70 
		}
		
		la var csfood3dusd_e "Consumption of Food items in past 3d (USD)"
		la var csnonfood2wusd_e "Consumption of Non Food items in past 2w (USD)"
		la var cshealthedu2wusd_e "Consumption of Health and Education items in past 2w (USD)"
		la var csdurable2wusd_e "Consumption of Durable items in past 2w(USD)"
		la var cstot2wusd_e "Total Consumption in past 2w (USD)"
	
		
	* Drop unused construction 
		drop  csfood3d_e csnonfood2w_e cshealthedu2w_e csdurable2w_e		
	

** SAVINGS **		

	// Flow -- Aggregated 

		sum save4wusd_e saveusdprev7d_e saveusd7d_e save4wusd_b save7dusd_b
		
	// Flow - Average
		egen saveusdavg7d_e = rowmean (saveusdprev7d_e saveusd7d_e) if r3==1 | r2==1 | r1==1
			la var saveusdavg7d_e "Savings: Savings Flow 7d Avg"
	
	// Stock --
		* Disaggregated for p2_b, p1_e2w, p1_e5m, p2_e2w2w p3_b p1_e12m 
		* Aggregated for p1_b

		egen savstock_e = rowtotal (savesusuamtusd_e saveclubamtusd_e savebankamtusd_e savewpersonamtusd_e savewselfamtusd_e saveothamtusd_e) if p1_e3wk==1| p2_e2w2w==1 | p1_e5m==1 | p1_e12m ==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
			replace savstock_e = . if round == 6
			la var savstock_e "Savings Stock (USD)"
		
		egen savstock_b = rowtotal (savesusuamtusd_b saveclubamtusd_b savebankamtusd_b savewpersonamtusd_b savewselfamtusd_b saveothamtusd_b) if p2==1 | p3==1
			replace savstock_b = savingsamtusd_b if p1==1
			la var savstock_b "Savings Stock (USD)"
			
	// Outliers 
		foreach x in savstock {
			foreach p in b e { 
				sum `x'_`p', d
				gen `x'p99_`p' = cond(`x'_`p'<r(p99) &`x'_`p'!=. , `x'_`p', r(p99)) if `x'_`p'!=.
			}
		}	

	la var savstockp99_e "Savings Stock (USD) (capped 99th)"		
	
	* Rescale savings baseline variable
	gen savstock_100p99_b = savstockp99_b/100
	la var savstock_100p99_b "Savings stock (100s of USD) (capped 99th)"
	 
** BUSINESS EXPENDITURE **
 
	// LONG TERM :: Stocks -- From EA
	
		egen bizstockraw_e = rowtotal (*rawmatvalusd_e) if p1_e5m==1 | p1_e12m ==1 | p2_e12m==1 | p3_e12m==1, m
			la var bizstockraw_e "Biz Stock: Raw Material (USD)"
		
		egen bizstockinvent_e = rowtotal (*mercsvalusd_e) if p1_e5m==1| p1_e12m ==1 | p3_e12m==1
			la var bizstockinvent_e "Biz Stock: Inventory   (USD)"
		
		egen bizstockequip_e = rowtotal (*equipvalusd_e ) if p1_e5m==1 | p1_e12m ==1 | p2_e12m==1 | p3_e12m==1, m
			la var bizstockequip_e "Biz Stock: Equipment (USD)"
		
		egen bizstockstruct_e = rowtotal (*structvalusd_e) if p1_e5m==1 | p1_e12m ==1 | p2_e12m==1 | p3_e12m==1, m
			la var bizstockstruct_e "Biz Stock: Structure (USD)"
			
		egen bizstocktot_e = rowtotal (bizstockraw_e bizstockinvent_e bizstockequip_e bizstockstruct_e) if p1_e5m==1 | p1_e12m ==1 | p2_e12m==1 | p3_e12m==1
			la var bizstocktot_e "Business Stock (USD)"
		
		* Capped
		sum bizstocktot_e, d
		gen bizstocktotp99_e = cond(bizstocktot_e>r(p99), r(p99), bizstocktot_e)  if bizstocktot_e!=. 
		la var bizstocktotp99_e "Business Stock (USD) Capped 99th"
		
		
		gen bizstockfixedcost_e = .
	 
	// SHORT TERM :: Flows -- from the EA for phase 2 and 3 and outside the table for phase 1 
  		
		egen bizexpraw_e = rowtotal(shop2wmaterialsamtusd_e table2wmaterialsamtusd_e buysell2wmaterialsamtusd_e pettytrade2wmaterialsamtusd_e trade2wmaterialsamtusd_e office2wmaterialsamtusd_e carload2wmaterialsamtusd_e carwash2wmaterialsamtusd_e moto2wmaterialsamtusd_e carryload2wmaterialsamtusd_e guard2wmaterialsamtusd_e houseclswp2wmaterialsamtusd_e scavenge2wmaterialsamtusd_e beg2wmaterialsamtusd_e farm2wmaterialsamtusd_e drugsell2wmaterialsamtusd_e  stealing2wmaterialsamtusd_e gambling2wmaterialsamtusd_e smallbiz2wmaterialsamtusd_e constr2wmaterialsamtusd_e fish2wmaterialsamtusd_e goldrubber2wmaterialsamtusd_e other2wmaterialsamtusd_e   ) if (p2_e2wks ==1 | p2_e2w2w ==1| p3_e2w==1 | p3_e5w==1)	
		replace bizexpraw_e = 	materialsamtusd_e if p1_e3wks ==1
			la var bizexpraw_e "Biz Exp: Raw Material (2w USD)"
		
		egen bizexpinvent_e = rowtotal(shop2winventoryamtusd_e  table2winventoryamtusd_e   buysell2winventoryamtusd_e   pettytrade2winventoryamtusd_e   trade2winventoryamtusd_e   office2winventoryamtusd_e   carload2winventoryamtusd_e   carwash2winventoryamtusd_e   moto2winventoryamtusd_e   carryload2winventoryamtusd_e   guard2winventoryamtusd_e   houseclswp2winventoryamtusd_e   scavenge2winventoryamtusd_e   beg2winventoryamtusd_e   farm2winventoryamtusd_e   drugsell2winventoryamtusd_e    stealing2winventoryamtusd_e gambling2winventoryamtusd_e smallbiz2winventoryamtusd_e constr2winventoryamtusd_e fish2winventoryamtusd_e goldrubber2winventoryamtusd_e other2winventoryamtusd_e) if (p2_e2wks ==1 | p2_e2w2w ==1| p3_e2w==1 | p3_e5w==1 )	
		replace bizexpinvent_e = inventoryamtusd_e if p1_e3wks ==1
			la var bizexpinvent_e "Biz Exp: Inventory (2w USD)"
		
		egen bizexpequip_e = rowtotal(shop2wequipmentamtusd_e table2wequipmentamtusd_e buysell2wequipmentamtusd_e pettytrade2wequipmentamtusd_e trade2wequipmentamtusd_e office2wequipmentamtusd_e carload2wequipmentamtusd_e carwash2wequipmentamtusd_e moto2wequipmentamtusd_e carryload2wequipmentamtusd_e guard2wequipmentamtusd_e houseclswp2wequipmentamtusd_e scavenge2wequipmentamtusd_e beg2wequipmentamtusd_e farm2wequipmentamtusd_e drugsell2wequipmentamtusd_e   stealing2winventoryamtusd_e gambling2winventoryamtusd_e smallbiz2winventoryamtusd_e constr2winventoryamtusd_e fish2winventoryamtusd_e goldrubber2winventoryamtusd_e other2winventoryamtusd_e) if (p2_e2wks ==1 | p2_e2w2w ==1| p3_e2w==1 | p3_e5w==1)
		egen temp = rowtotal (equipmentamtusd_e equipmentothamtusd_e) 
		replace bizexpequip_e = temp if p1_e3wks ==1
		drop temp
			la var bizexpequip_e "Biz Exp: Equipment (2w USD)"
		
		egen bizexpstruct_e = rowtotal(shop2wbizstructamtusd_e table2wbizstructamtusd_e buysell2wbizstructamtusd_e pettytrade2wbizstructamtusd_e trade2wbizstructamtusd_e office2wbizstructamtusd_e carload2wbizstructamtusd_e carwash2wbizstructamtusd_e moto2wbizstructamtusd_e carryload2wbizstructamtusd_e guard2wbizstructamtusd_e houseclswp2wbizstructamtusd_e scavenge2wbizstructamtusd_e beg2wbizstructamtusd_e farm2wbizstructamtusd_e drugsell2wbizstructamtusd_e  stealing2winventoryamtusd_e gambling2winventoryamtusd_e smallbiz2winventoryamtusd_e constr2winventoryamtusd_e fish2winventoryamtusd_e goldrubber2winventoryamtusd_e other2winventoryamtusd_e) if (p2_e2wks ==1 | p2_e2w2w ==1| p3_e2w==1 | p3_e5w==1)
		* We don't have that at phase 1
		replace bizexpstruct_e = bizstructamtusd_e if p1_e3wks ==1
			la var bizexpstruct_e "Biz Exp: Structure (2w USD)"
		
		* At phase 1, we only have rent and storage
		egen bizexpfixedcost_e = rowtotal(bizrentamtusd_e bizstorageamtusd_e  bizfeesamtusd_e bizsectyamtusd_e bizemployeesamtusd_e bizcorruptionamtusd_e  biztransportamtusd_e bizotheramtusd_e) if  (p1_e3wks ==1 | p2_e2wks ==1 | p2_e2w2w ==1| p3_e2w==1 | p3_e5w==1)
			la var bizexpfixedcost_e "Biz Exp: Fixed Cost (3w/2w USD)"	
			
		egen bizexptot_e = rowtotal (bizexpraw_e bizexpinvent_e bizexpequip_e bizexpstruct_e bizexpfixedcost_e) if (p1_e3wks ==1 | p2_e2wks ==1 | p2_e2w2w ==1| p3_e2w==1 | p3_e5w==1), m
			la var bizexptot_e "Business investment in past 2w (USD)" 
 
		* Capped
		sum bizexptot_e, d
		gen bizexptotp99_e = cond(bizexptot_e>r(p99), r(p99), bizexptot_e)  if bizexptot_e!=. 
		la var bizexptotp99_e "Business investment in past 2w (USD) Capped"
		
** WEALTH INDEX **		
	
	* Harmonize variables between endline and baseline
	
		* At baseline we asked "How many days in the last 7 days did you sleep hungry?"
		* At endline we asked about the past 2w. We need a variable that has the same name for the loop.
	 
			gen slphungry_e=slphungry2wdys_e
			gen slphungry_b=slphungry7dx_b
		
		* At p1_b we asked "Land in Town (No Unit)"
		* At p2_b and p3_b we asked Land in Town and then Unit:
		
			replace landtown_b=0 if landtown_b==. & p1==1
	
		* ownhouse is missin at p1_b. We replace missing values in p1 baseline with 0
		
			replace ownhouse_b=0 if ownhouse_b==. & p1==1
	 
	foreach p in b e {				
				
	// Wealth Index
		
		gen wealth_indexstd_`p' = .
			la var wealth_indexstd_`p' "Index of wealth -- housing quality and assets (standard normal)"	
			
		* Censor outliers (Assets)

			foreach v of varlist rooms_`p' bicycles_`p' motorcycles_`p' singlebarrelgun_`p' pistol_`p' knife_`p' cutlass_`p' mattresses_`p' generator_`p' coalpots_`p' radios_`p' tvs_`p' mats_`p' tables_`p' wheelbarrow_`p' oillantern_`p' kerosenelanterns_`p' battlanterns_`p' torch_`p' landtown_`p' farmland_`p' landdeeds_`p' watch_`p' phones_`p' shoes_`p' {
				sum `v', d
				replace `v'=r(p99) if `v'>r(p99) & `v'!=. & `v'>6
			}
				
			foreach v of varlist books_`p' chairs_`p' shirts_`p' trousers_`p' {
				sum `v', d
				replace `v'=r(p95) if `v'>r(p95) & `v'!=.
			} 
		
		* Construct housing quality dummies 

			gen dwellingqual_`p' = .
				la var dwellingqual_`p' "Wealth: 1 if dwelling is high quality"
			
			gen wallsqual_`p' = .
				la var wallsqual_`p' "Wealth: 1 if walls are high quality"
			
			gen floorqual_`p' = .
				la var floorqual_`p' "Wealth: 1 if floor is high quality"
			
			gen roofqual_`p' = .
				la var roofqual_`p' "Wealth: 1 if roof is high quality"
			
			gen batheaccess_`p' = .
				la var batheaccess_`p' "Wealth: 1 if has access to bathe (private or communal)"
			
			gen toiletqual_`p' = .
				la var toiletqual_`p' "Wealth: 1 if toilet is high quality"
			
			gen placedry_`p' = .
				la var placedry_`p' "Wealth: 1 if the place where they sleep is dry"
					

			* Place where they sleep 
				* High quality == House/Hut/Shack/ Room in a house // Apartment
				* Low quality == Abandoned building, In a vehicle, Outside, Market House, Barbbing shop, Booth, Cookshop,Ghetto house, Phone booth , Video club, Video club/business, Warehouse
				replace dwellingqual_`p' = (dwelling_`p'==1 | dwelling_`p'==3) if dwelling_`p'!=.
			
			* Walls 
				* High quality == Zinc/Metal, Cement/Stone blocks, Plywood/Reused wood, Wood planks/Shingles
				* Low quality ==Mud and sticks, Dirt block, Straw/Thatch/Mats, Cane/Palm/Trunks, Mud bricks 
				replace wallsqual_`p' = (walls_`p'==1| walls_`p'==2 | walls_`p'==8 | walls_`p'==10) if walls_`p'!=.
			
			* Floor 
				* High quality == Concrete/Stone 
				* Low quality ==Red earth, Wood, Bare ground, Other
				replace floorqual_`p' = (floor_`p'==1) if floor_`p'!=.
			
			* Roof 
				* High quality == Zinc/Metal, Concrete/Cement
				* Low quality ==  Tarpaulin/Plastic, Thatch/Palm leaf, Wood planks, Asbestos/Shingles
				replace roofqual_`p' = (roof_`p'==1 | roof_`p'==7) if roof_`p'!=.
	
			* Bath 
				* High quality == Private bathroom, Community bathroom 
				* Low quality ==River / Beach / Outside
				replace batheaccess_`p' = (bathe_`p'==1 | bathe_`p'==2) if bathe_`p'!=.

			* Toilet 
				* High quality == Own flush toilet, Common flush toilet, Own latrine
				* Low quality ==Bush, Common pit latrine
				replace toiletqual_`p' = (toilet_`p' ==2 | toilet_`p' ==3| toilet_`p' ==4) if toilet_`p'!=.
					
			* 1 if the place they stay is dry
				replace placedry_`p' = (sleepdry_`p'==1) if sleepdry_`p'!=.
			
	
		foreach phase in 1 2 3 {
			foreach round in 1 2 3 4 5 6 {
			
		* Replace missing values with median
		
			foreach v of varlist dwellingqual_`p' wallsqual_`p' floorqual_`p' roofqual_`p' batheaccess_`p' toiletqual_`p' placedry_`p' ownhouse_`p' rooms_`p' bicycles_`p' motorcycles_`p' singlebarrelgun_`p' pistol_`p' knife_`p' cutlass_`p' mattresses_`p' generator_`p' coalpots_`p' radios_`p' tvs_`p' books_`p' mats_`p' chairs_`p' tables_`p' wheelbarrow_`p' oillantern_`p' kerosenelanterns_`p' battlanterns_`p' torch_`p' landtown_`p' farmland_`p' landdeeds_`p' watch_`p' phones_`p' shoes_`p' shirts_`p' trousers_`p' eat1dx_`p' slphungry_`p' {
				cap egen median = median(`v') if p`phase'==1 & r`round'==1
				cap replace `v'=median if p`phase'==1 & r`round'==1 & `v'==.
				cap drop median
			}
		 
		* Wealth index 
		
			sum dwellingqual_`p' wallsqual_`p' floorqual_`p' roofqual_`p' batheaccess_`p' toiletqual_`p' placedry_`p' ownhouse_`p' rooms_`p' bicycles_`p' motorcycles_`p' singlebarrelgun_`p' pistol_`p' knife_`p'   mattresses_`p' generator_`p' coalpots_`p' radios_`p' tvs_`p' books_`p' mats_`p' chairs_`p' tables_`p' wheelbarrow_`p' oillantern_`p' kerosenelanterns_`p' battlanterns_`p' torch_`p' landtown_`p' farmland_`p' landdeeds_`p' watch_`p' phones_`p' shoes_`p' shirts_`p' trousers_`p' eat1dx_`p' slphungry_`p' if p`phase'==1 & r`round'==1
			cap pca dwellingqual_`p' wallsqual_`p' floorqual_`p' roofqual_`p' batheaccess_`p' toiletqual_`p' placedry_`p' ownhouse_`p' rooms_`p' bicycles_`p' motorcycles_`p' singlebarrelgun_`p' pistol_`p' knife_`p'   mattresses_`p' generator_`p' coalpots_`p' radios_`p' tvs_`p' books_`p' mats_`p' chairs_`p' tables_`p' wheelbarrow_`p' oillantern_`p' kerosenelanterns_`p' battlanterns_`p' torch_`p' landtown_`p' farmland_`p' landdeeds_`p' watch_`p' phones_`p' shoes_`p' shirts_`p' trousers_`p' eat1dx_`p' slphungry_`p' if p`phase'==1 & r`round'==1, factors(3) 
			cap predict wealth_`p' if p`phase'==1 & r`round'==1, score
		 	
			cap summ wealth_`p' if p`phase'==1 & r`round'==1, d
			cap replace wealth_`p' = r(p99) if wealth_`p'>r(p99) & wealth_`p'!=. & p`phase'==1 & r`round'==1
			
			cap summ wealth_`p' if p`phase'==1 & r`round'==1, d
			cap replace wealth_`p' = r(p1) if wealth_`p'<r(p1) & wealth_`p'!=. & p`phase'==1 & r`round'==1
			
			cap egen w = std(wealth_`p') if p`phase'==1 & r`round'==1
			cap replace wealth_indexstd_`p' = w if p`phase'==1 & r`round'==1
			cap drop w wealth_`p'

		}
		}
		}
		
** AGGRESSION, CRIME, AND ANTI-SOCIAL BEHAVIOR **	

	// ANTISOCIAL BEHAVIORS (p1_e5m, p3_b, p1_e12m, p1_b, p2_b, p2_e2w, p3_e2w)
	
		foreach p in b e {	
		 
			sum asb_reactlose_`p' asb_reacthit_`p' asb_reactdefend_`p' asb_reacttease_`p' asb_proontop_`p' asb_provandalize_`p' asb_procompetitor_`p' asb_prophysforce_`p' asb_procuss_`p'
				
			* Positive questions: Change to 0-No 1-One one time 2-Sometimes 3-Everytime
				foreach x in asb_reactlose asb_reacthit asb_reactdefend asb_reacttease asb_proontop asb_provandalize asb_procompetitor asb_prophysforce asb_procuss {
					gen `x'_resc_`p' = `x'_`p'*-1+4
						local lab: var lab `x'_`p'
						la var `x'_resc_`p' "Rescaled: `lab'"
				}
				
			* Analyze responses 
				sum asb_reactlose_resc_`p' asb_reacthit_resc_`p' asb_reactdefend_resc_`p' asb_reacttease_resc_`p' asb_proontop_resc_`p' asb_provandalize_resc_`p' asb_procompetitor_resc_`p' asb_prophysforce_resc_`p' asb_procuss_resc_`p'
				pwcorr asb_reactlose_resc_`p' asb_reacthit_resc_`p' asb_reactdefend_resc_`p' asb_reacttease_resc_`p' asb_proontop_resc_`p' asb_provandalize_resc_`p' asb_procompetitor_resc_`p' asb_prophysforce_resc_`p' asb_procuss_resc_`p' 
				factor asb_reactlose_resc_`p' asb_reacthit_resc_`p' asb_reactdefend_resc_`p' asb_reacttease_resc_`p' asb_proontop_resc_`p' asb_provandalize_resc_`p' asb_procompetitor_resc_`p' asb_prophysforce_resc_`p' asb_procuss_resc_`p' 

			* Generate declared anitsocial behavior index for all
				egen asb_`p' = rowtotal(asb_reactlose_resc_`p' asb_reacthit_resc_`p' asb_reactdefend_resc_`p' asb_reacttease_resc_`p' asb_proontop_resc_`p' asb_provandalize_resc_`p' asb_procompetitor_resc_`p' asb_prophysforce_resc_`p' asb_procuss_resc_`p'), missing
					la var asb_`p' "AntiSocial Behavior Index (0-27) Add Index of 9 questions"
				
				bysort phase round: summ asb_`p'
				
			* Create versions of the index that only include high/low emphasis components
				egen asb_g1_`p' = rowtotal(asb_reactlose_resc_`p' asb_reacthit_resc_`p' asb_reactdefend_resc_`p' asb_reacttease_resc_`p' asb_proontop_resc_`p' asb_procompetitor_resc_`p' asb_prophysforce_resc_`p' asb_procuss_resc_`p'), missing
					la var asb_g1_`p' "AntiSocial Behavior Index, emphasis greater than 1" /// See "variable construction/CBT Training Emphasis.xlsx"
					
				egen asb_le1_`p' = rowtotal(asb_provandalize_resc_`p'), m
					la var asb_le1_`p' "AntiSocial Behavior Index, emphasis less than or equal to 1" /// See "variable construction/CBT Training Emphasis.xlsx"
					
				egen asb_g15_`p' = rowtotal(asb_reactlose_resc_`p' asb_reacttease_resc_`p' asb_proontop_resc_`p' asb_procuss_resc_`p'), missing
					la var asb_g15_`p' "AntiSocial Behavior Index, emphasis greater than 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"
					
				egen asb_le15_`p' = rowtotal(asb_reactdefend_resc_`p' asb_reacthit_resc_`p' asb_procompetitor_resc_`p' asb_provandalize_resc_`p' asb_prophysforce_resc_`p'), m
					la var asb_le15_`p' "AntiSocial Behavior Index, emphasis less than or equal to 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"				
			
				gen asb_g2_`p' = .
					la var asb_g2_`p' "AntiSocial Behavior Index, emphasis greater than 2" /// See "variable construction/CBT Training Emphasis.xlsx"
					
				egen asb_le2_`p' = rowtotal(asb_reactdefend_resc_`p' asb_reacthit_resc_`p' asb_procompetitor_resc_`p' asb_provandalize_resc_`p' asb_prophysforce_resc_`p' asb_reactlose_resc_`p' asb_reacttease_resc_`p' asb_proontop_resc_`p' asb_procuss_resc_`p'), m
					la var asb_le2_`p' "AntiSocial Behavior Index, emphasis less than or equal to 2" /// See "variable construction/CBT Training Emphasis.xlsx"	

			}
		 
		// HOSTILE BEHAVIORS (from psychosocial questions) (all surveys)
		
		foreach p in b e {	
	
			* Variables for p1_e3wks, p2_e2wks, p3_e2w
				sum badreact_`p' badadvice_`p' hardjokes_`p' cheat_`p' troublesome_`p' frustrated_`p' threaten_`p' takethings_`p' selfdiscipline_`p'
				tab1 badreact_`p' badadvice_`p' hardjokes_`p' cheat_`p' troublesome_`p' frustrated_`p' threaten_`p' takethings_`p' selfdiscipline_`p'
			* Negative questions: Change to 0-Never, 1-One one time, 2-Sometimes, 3-Everytime

				foreach x in badreact badadvice hardjokes cheat troublesome frustrated threaten takethings baddestroy {
					gen `x'_resc_`p' = `x'_`p'*-1 + 4	
						local lab: var lab `x'_`p'
						la var `x'_resc_`p' "Rescaled: `lab'"
				}

			* Positive questions: Change to 0-Everytime, 1-Sometimes, 2-One one time, 3-Never
				foreach x in selfdiscipline {
					gen `x'_resc_`p' = `x'_`p'-1
						local lab: var lab `x'_`p'
						la var `x'_resc_`p' "Rescaled: `lab'"
				}

			* Analyze responses 
				summ badreact_resc_`p' badadvice_resc_`p' hardjokes_resc_`p' cheat_resc_`p' baddestroy_resc_`p' troublesome_resc_`p' frustrated_resc_`p' threaten_resc_`p' takethings_resc_`p' selfdiscipline_resc_`p' 
				pwcorr badreact_resc_`p' badadvice_resc_`p' hardjokes_resc_`p' cheat_resc_`p' baddestroy_resc_`p' troublesome_resc_`p' frustrated_resc_`p' threaten_resc_`p' takethings_resc_`p' selfdiscipline_resc_`p' 
				factor badreact_resc_`p' badadvice_resc_`p' hardjokes_resc_`p' cheat_resc_`p' baddestroy_resc_`p' troublesome_resc_`p' frustrated_resc_`p' threaten_resc_`p' takethings_resc_`p' selfdiscipline_resc_`p' 

			* Generate declared hostility index
				egen hostility_`p' = rowtotal(badreact_resc_`p' badadvice_resc_`p' hardjokes_resc_`p' baddestroy_resc_`p' cheat_resc_`p' troublesome_resc_`p' frustrated_resc_`p' threaten_resc_`p' takethings_resc_`p' selfdiscipline_resc_`p'), m
					la var hostility_`p' "Hostile Behavior Index (0-30) Additive Index of 10 Survey Questions from the psychological section"
					
				bysort phase round: summ hostility_`p'

			* Create versions of the index that only include high/low emphasis components
				egen hostility_g1_`p' = rowtotal(badreact_resc_`p' badadvice_resc_`p' hardjokes_resc_`p' cheat_resc_`p' troublesome_resc_`p' frustrated_resc_`p' threaten_resc_`p' takethings_resc_`p' selfdiscipline_resc_`p'), m
					la var hostility_g1_`p' "Hostility Index, emphasis greater than 1" /// See "variable construction/CBT Training Emphasis.xlsx"
					
				egen hostility_le1_`p' = rowtotal(baddestroy_resc_`p'), m
					la var hostility_le1_`p' "Hostility Index, emphasis less than or equal to 1" /// See "variable construction/CBT Training Emphasis.xlsx"
					
				egen hostility_g15_`p' = rowtotal(badreact_resc_`p' badadvice_resc_`p' cheat_resc_`p' troublesome_resc_`p' frustrated_resc_`p' threaten_resc_`p' takethings_resc_`p' selfdiscipline_resc_`p'), m
					la var hostility_g15_`p' "Hostility Index, emphasis greater than 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"
					
				egen hostility_le15_`p' = rowtotal(baddestroy_resc_`p' hardjokes_resc_`p'), m
					la var hostility_le15_`p' "Hostility Index, emphasis less than or equal to 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"
					
				egen hostility_g2_`p' = rowtotal(badreact_resc_`p' troublesome_resc_`p' frustrated_resc_`p' threaten_resc_`p' takethings_resc_`p' selfdiscipline_resc_`p'), m
					la var hostility_g2_`p' "Hostility Index, emphasis greater than 2" /// See "variable construction/CBT Training Emphasis.xlsx"
					
				egen hostility_le2_`p' = rowtotal(baddestroy_resc_`p' hardjokes_resc_`p' badadvice_resc_`p' cheat_resc_`p'), m
					la var hostility_le2_`p' "Hostility Index, emphasis less than or equal to 2" /// See "variable construction/CBT Training Emphasis.xlsx"
	
			}
			
		/* Hostility should be missing for round 2 */
		replace hostility_e = . if round == 2
		foreach x in g1 le1 g15 le15 g2 le2 {
			replace hostility_`x'_e = . if round == 2
		}

		/* Combine Barrett ASB and hostility indices */
		foreach p in b e {	
			foreach x in badreact_resc_`p' badadvice_resc_`p' hardjokes_resc_`p' baddestroy_resc_`p' cheat_resc_`p' 		///
								troublesome_resc_`p' frustrated_resc_`p' threaten_resc_`p' takethings_resc_`p' 				///
								selfdiscipline_resc_`p' asb_reactlose_resc_`p' asb_reacthit_resc_`p' 						///
								asb_reactdefend_resc_`p' asb_reacttease_resc_`p' asb_proontop_resc_`p' 						///
								asb_provandalize_resc_`p' asb_procompetitor_resc_`p' asb_prophysforce_resc_`p' 				///
								asb_procuss_resc_`p' {
					if ("`p'" == "b") qui sum `x' if round == 1, d
					if ("`p'" == "e") qui sum `x', d
					qui gen Z_`x' = (`x'-r(mean))/r(sd)
			}
			egen asbhostil_`p' = rowtotal(Z_*), m
			if ("`p'" == "b") qui sum asbhostil_`p' if round == 1, d
			if ("`p'" == "e") qui sum asbhostil_`p', d			
			qui replace asbhostil_`p' = (asbhostil_`p'-r(mean))/r(sd)
				la var asbhostil_`p' "Antisocial behavior index (Barrett ASB and Hostility, z 19 standardized components)"
			drop Z_* 
			
			* Create for 
			egen asbhostil1_`p' = rowtotal(badreact_resc_`p' badadvice_resc_`p' hardjokes_resc_`p' baddestroy_resc_`p' cheat_resc_`p' 		///
								troublesome_resc_`p' frustrated_resc_`p' threaten_resc_`p' takethings_resc_`p' 				///
								selfdiscipline_resc_`p' asb_reactlose_resc_`p' asb_reacthit_resc_`p' 						///
								asb_reactdefend_resc_`p' asb_reacttease_resc_`p' asb_proontop_resc_`p' 						///
								asb_provandalize_resc_`p' asb_procompetitor_resc_`p' asb_prophysforce_resc_`p' 				///
								asb_procuss_resc_`p'),m
		}
		// Depression and distress
		
		foreach p in b {	
			foreach x in baddo badhear badsad badtired badeat badimportant badtalk badspoiled badfrust badspirit baddry badsat badburn {
				gen `x'_resc_`p' = `x'_`p'*-1 + 4	
					local lab: var lab `x'_`p'
					la var `x'_resc_`p' "Rescaled: `lab'"
			}
			
			// Creating Depression index, ADD NEG
			egen depression_`p' = rowtotal(baddo_resc_`p' badhear_resc_`p' badsad_resc_`p' badtired_resc_`p' badeat_resc_`p' badimportant_resc_`p'), missing
				lab var depression_`p' "Depression index"
				
			// Creating Local Distress index, ADD NEG
			egen distress_`p' = rowtotal(badtalk_resc_`p' badspoiled_resc_`p' badfrust_resc_`p' badspirit_resc_`p' baddry_resc_`p' badsat_resc_`p' badburn_resc_`p'), missing
				lab var distress_`p' "Local Distress index"	
		}
		
		foreach p in e {	
			foreach x in baddo badhear badsad badtired badeat badimportant badtalk badspoiled badfrust badspirit baddry badsat badburn {
				gen `x'_resc_`p' = `x'_`p'*-1 + 4	
					local lab: var lab `x'_`p'
					la var `x'_resc_`p' "Rescaled: `lab'"
			}
			
			// Creating Depression index, ADD NEG
			egen depression_`p' = rowtotal(baddo_resc_`p' badhear_resc_`p' badsad_resc_`p' badtired_resc_`p' badeat_resc_`p' badimportant_resc_`p'), missing
				lab var depression_`p' "Depression index"
		}
		
		// PTSD 
	
		foreach x in thinkbad baddream badagain badbody  badaway {
					gen `x'_resc_e = `x'_e * (-1) + 4
					local lab: var lab `x'_e
					la var `x'_resc_e "`lab' (0-3) ADD MORE PTSD"
				}
			
		egen distress_e=rowtotal(thinkbad_resc_e baddream_resc_e badagain_resc_e badbody_resc_e  badaway_resc_e badtalk_resc_e badspoiled_resc_e badfrust_resc_e badspirit_resc_e baddry_resc_e badsat_resc_e badburn_resc_e), m
			qui sum distress_e
			qui replace distress_e = (distress_e-r(mean))/r(sd)
			la var distress_e "Distress/PTSD index, Z"

		
		
		// Create mental health index
		foreach x in depression_b distress_b {
			qui sum `x' if round == 1
			qui gen stdtemp_`x' = (`x' - r(mean))/r(sd)
		}
		egen mentalhealth_z_b = rowtotal(stdtemp_*), m
		qui sum mentalhealth_z_b if round == 1
		qui replace mentalhealth_z_b = (mentalhealth_z_b-r(mean))/r(sd)
		la var mentalhealth_z_b "Standardized index of depression and distress"
		drop stdtemp_*
		
		// SUBJECTIVE WELL-BEING LADDER
		
		gen ladder1yr_change_e = laddernow_e - ladder1yrago_e
		la var ladder1yr_change_e "Change in subj. well-being from 1 year ago to now (-10 to 10)"
		
		gen ladder5yr_change_e = ladder5yr_e - laddernow_e
		la var ladder5yr_change_e "Change (expected) in subj. well-being from now to 5 yrs from now (-10 to 10)"
		

		egen subwellbeing_e = rowtotal(happiness_e satisfaction_e health_e),m
		la var subwellbeing_e "Subjective Well-Being Index (0-30) ADD MORE WELL-BEING"
		
		* RELATIVE WELL-BEING
		egen relwellbeing_e = rowtotal(ladderrich_e ladderresp_e ladderpower_ ladderaccess_e), m
		la var relwellbeing_e "Relative Well-Being Index (0-40) ADD MORE WELL-BEING"
		
		egen relwellbeing1yr_e = rowtotal(ladderrich1yr_e ladderresp1yr_e ladderpower1yr_ ladderaccess1yr_e), m
		la var relwellbeing1yr_e "Future Relative Well-Being Index (0-40) ADD MORE WELL-BEING"
	
		
		
	// HUSTLE 
	
		* In phase 1 baseline, we have a different version 
			 
			gen steallast_wks_b = steallast_b if steallastunit_b==2 & p1==1
			replace steallast_wks_b = steallast_b/7 if steallastunit_b==1 & p1==1
			replace steallast_wks_b = steallast_b*4 if steallastunit_b==3 & p1==1
			
			gen steals_p1_b = (stealhustle_b==1 | steal_b==1 | (steallast_wks_b>0 & steallast_wks_b!=.)) if p1==1
			gen steals_felony_p1_b = (steals_p1_b==1 & stealmuggerever_b==1) if p1==1

			gen stealnb_p1_b=steal7d_b*4
			replace stealnb_p1_b=4 if steals_p1_b==1 & stealnb_p1_b==.
			replace stealnb_p1_b=0 if steals_p1_b==0 & stealnb_p1_b==.
	 
		*  Harmonise 2w (Endline) and 4w (Baseline) into one variable
			foreach y in stealtakethings stealmistakecorr stealscrape stealpickpocket stealscam stealblackdeed stealmugger stealarmedrob {
				gen `y'_b = `y'4w_b
				gen `y'_e = `y'2w_e
				replace `y'_e=`y'4w_e/2 if `y'_e==.
				
				gen `y'x_b = `y'4wx_b
				gen `y'x_e = `y'2wx_e
			}
			
			* stealblackdeed4wx_e oesn't exist because it was not asked at p1_e3wks
			
			foreach y in stealtakethings stealmistakecorr stealscrape stealpickpocket stealscam stealmugger stealarmedrob stealblackdeed {
				cap replace `y'x_e=`y'4wx_e/2 if `y'x_e==.
				replace `y'x_e = 0 if missing(`y'x_e)
			} 
	 
		sum stealtakethings_b stealtakethingsx_b stealmistakecorr_b stealmistakecorrx_b stealscrape_b stealscrapex_b  stealpickpocket_b stealpickpocketx_b stealscam_b stealscamx_b  stealblackdeed_b stealblackdeedx_b stealmugger_b stealmuggerx_b  stealarmedrob_b stealarmedrobx_b 
 
		foreach p in b e {	
	
		* Variables 
			sum hupeerpickpocket_`p' hupeerscam_`p' hupeermugger_`p' hupeerarmedrob_`p' stealtakethings_`p' stealtakethingsx_`p' stealmistakecorr_`p' stealmistakecorrx_`p' stealscrape_`p' stealscrapex_`p' stealpickpocket_`p' stealpickpocketx_`p' stealscam_`p' stealscamx_`p' stealblackdeed_`p' stealmugger_`p' stealmuggerx_`p' stealarmedrob_`p' stealarmedrobx_`p' stealweapon_`p' stealweaponspecify_`p' stealweaponspecifyoth_`p' stealsurvive_`p'

		* Stealing and crime indicators
		
			gen steals_`p' = (stealtakethings_`p' == 1 | stealmistakecorr_`p' == 1 | stealscrape_`p' == 1 | stealpickpocket_`p' == 1 | stealscam_`p' == 1 | stealblackdeed_`p' == 1 | stealmugger_`p' == 1 | stealarmedrob_`p' == 1 | stealsurvive_`p' == 1) if stealtakethings_`p'!=.
			replace steals_b=steals_p1_b if p1==1 
				la var steals_`p' "Stealing: 1 if yes to any stealing questions in past 2 weeks"
			
			gen steals_felony_`p' = (stealmugger_`p' == 1 | stealarmedrob_`p' == 1) if steals_`p'!=.
			replace steals_felony_b=steals_felony_p1_b if p1==1
				la var steals_felony_`p' "Stealing: 1 if yes to mugging or armed robbery in past 2 weeks"
			
			egen stealnb_`p' = rowtotal(stealtakethingsx_`p' stealmistakecorrx_`p' stealscrapex_`p' stealpickpocketx_`p' stealscamx_`p' stealblackdeedx_`p' stealmuggerx_`p' stealarmedrobx_`p' ) if steals_`p'!=.
			replace stealnb_b=stealnb_p1_b if p1==1 
				la var stealnb_`p' "Stealing: Nb of stealing activities in past 2 weeks (EL) or 4 weeks (BL)"
			
			egen stealnb_felony_`p' = rowtotal(stealmuggerx_`p' stealarmedrobx_`p' ) if steals_`p'!=.
				replace stealnb_felony_b=stealnb_p1_b if p1==1
				la var stealnb_felony_`p' "Stealing: Nb of felony stealing activities in past 2 weeks (EL) or 4 weeks (BL)"	
				
			egen stealnb_nonviol_`p' = rowtotal(stealtakethingsx_`p' stealmistakecorrx_`p' stealscrapex_`p' stealpickpocketx_`p' stealscamx_`p' stealblackdeedx_`p') if steals_`p'!=.
				replace stealnb_nonviol_b=stealnb_p1_b if p1==1
				la var stealnb_nonviol_`p' "Stealing: Nb of non-violent stealing activities in past 2 weeks (EL) or 4 weeks (BL)"				
			
			bysort phase round: summ steals_`p' steals_felony_`p' stealnb_`p'
			
			* Create version of stealing count usings only high/low emphasis components 
			egen stealnb_g1_`p' = rowtotal(stealtakethingsx_`p' stealmistakecorrx_`p' stealscrapex_`p' stealpickpocketx_`p' stealscamx_`p' stealblackdeedx_`p' stealmuggerx_`p' stealarmedrobx_`p' ) if steals_`p'!=.
				replace stealnb_g1_`p'=stealnb_p1_b if p1==1
				la var stealnb_g1_`p' "Number of stealing activities, emphasis greater than 1"
			gen stealnb_le1_`p' = .
				replace stealnb_le1_`p'=stealnb_p1_b if p1==1
				la var stealnb_le1_`p' "Number of stealing activities, emphasis less than or equal to 1"
				
			egen stealnb_g15_`p' = rowtotal(stealtakethingsx_`p' stealmistakecorrx_`p' stealscrapex_`p' stealpickpocketx_`p' stealscamx_`p' stealblackdeedx_`p' stealmuggerx_`p' stealarmedrobx_`p' ) if steals_`p'!=.
				replace stealnb_g15_`p'=stealnb_p1_b if p1==1
				la var stealnb_g15_`p' "Number of stealing activities, emphasis greater than 1.5"
			gen stealnb_le15_`p' = .
				replace stealnb_le15_`p'=stealnb_p1_b if p1==1
				la var stealnb_le15_`p' "Number of stealing activities, emphasis less than or equal to 1.5"
				
			egen stealnb_g2_`p' = rowtotal(stealtakethingsx_`p' stealblackdeedx_`p' stealmuggerx_`p') if steals_`p'!=.
				replace stealnb_g2_`p'=stealnb_p1_b if p1==1
				la var stealnb_g2_`p' "Number of stealing activities, emphasis greater than 2"
			egen stealnb_le2_`p' = rowtotal(stealmistakecorrx_`p' stealscrapex_`p' stealpickpocketx_`p' stealscamx_`p' stealarmedrobx_`p'), m
				replace stealnb_le2_`p'=stealnb_p1_b if p1==1
				la var stealnb_le2_`p' "Number of stealing activities, emphasis less than or equal to 2"

		}	
	
	// Rescale Baseline Steal NB Components
			sum stealnb_nonviol_b if p1 != 1
			local nonviol = r(mean)

			sum stealnb_felony_b if p1 != 1
			local felony = r(mean)

			qui sum stealnb_b if p1 != 1
			local total = r(mean)

			local ratio_n = `total'/`nonviol'
			local ratio_f = `total'/`felony'

			replace stealnb_nonviol_b = stealnb_b/ `ratio_n' if p1 == 1
			replace stealnb_felony_b = stealnb_b / `ratio_f' if p1 == 1 

		
	// Number of drug sales
		qui replace drugsell2wx_e = 0 if missing(drugsell2wx_e) & (round == 5 | round == 6) & !missing(stealnb_e)

	// Number of crimes
		qui egen crimes2wx_e = rowtotal(stealnb_e drugsell2wx_e), missing
			la var crimes2wx_e "Number of thefts and drug deals in past 2 weeks"
 
 
	// FIGHTS, DISPUTES AND ARRESTS
		
		* Phase 1 Baseline had a different version. We populate phase 2 variables with phase 1's
			replace fightsmlneigh4w_b=palneigh_b/6 if p1==1
			replace fightphys4w_b=fights_b/6 if p1==1
			replace fightweapon4w_b=weapons_b/6 if p1==1
			replace fightweapon4w_b=0 if fightweapon4w_b==. & p1==1
			
		* Special case: Leaders and police 
			* (A) In some survey we asked 1 question: (p1_e3wks p1_e5m)
				* fightsmllead2w In the last 2 weeks up to now, how many small small palavas you have with a local leader or police?

			* (B) In some survey we asked 2 questions: (p2_e2wks p2_e2w2w p1_e7m p1_e12m p3_e2w p3_e5w)
				* fightsmlleader2w In the last 2 weeks up to now, how many small small palavas you have with a local leader?
				* fightsmlpolice2w In the last 2 weeks up to now, how many small small palavas you have with the police?
									
			* We want to keep them separated so we populate the second version with the first version.
				
			* Baseline (4w)
			 
				* P1 BL we have only pallead In the past 6 months, how many palavas have you had with a local leader or police?
					
					replace fightsmlleader4w_b = pallead_b/6*4 if p1==1
					replace fightsmlpolice4w_b = pallead_b/6*4 if p1==1
					replace fightbigleader4w_b = pallead_b/6*4 if p1==1
					replace fightbigpolice4w_b = pallead_b/6*4 if p1==1
				
				* P2 BL we have 
					* fightsmllead4w_b  	In the last four weeks up to now, how many small small palavas you have with a local leader or police?
					* fightbiglead4w_b	In the last four weeks up to now, how many big palavas you have with a local leader or police?
					
					replace fightsmlleader4w_b = fightsmllead4w_b/2 if p2==1
					replace fightsmlpolice4w_b = fightsmllead4w_b/2 if p2==1
					replace fightbigleader4w_b = fightbiglead4w_b/2 if p2==1
					replace fightbigpolice4w_b = fightbiglead4w_b/2 if p2==1
					
				* P3 BL, we have the correct version fightsmlleader4w_b fightsmlpolice4w_b fightbigleader4w_b fightbigpolice4w_b
					
			* Endline (2w)
			
				* P1 5m we have
					* fightsmllead2w	In the last 2 weeks up to now, how many small small palavas you have with a local leader or police?
					* fightbiglead2w	In the last 2 weeks up to now, how many big palavas you have with a local leader or police?

				replace fightsmlleader2w_e = fightsmllead2w_e/2 if p1_e5m==1
				replace fightsmlpolice2w_e = fightsmllead2w_e/2 if p1_e5m==1
				replace fightbigleader2w_e = fightbiglead2w_e/2 if p1_e5m==1
				replace fightbigpolice2w_e = fightbiglead2w_e/2 if p1_e5m==1
						 
				
				* P1 3wks we have 
					* fightsmllead4w	In the last four weeks up to now, how many small small palavas you have with a local leader or police?
					* fightbiglead4w	In the last four weeks up to now, how many big palavas you have with a local leader or police?

				replace fightsmlleader2w_e = fightsmllead4w_e/2*2 if p1_e3wks==1
				replace fightsmlpolice2w_e = fightsmllead4w_e/2*2 if p1_e3wks==1
				replace fightbigleader2w_e = fightbiglead4w_e/2*2 if p1_e3wks==1
				replace fightbigpolice2w_e = fightbiglead4w_e/2*2 if p1_e3wks==1
		
				* p2_e2wks p2_e2w2w, p1_e7m, p1_e12m, p1_e13m, p3_e2w, p3_e5w we have the correct version
			
				
			* Harmonize 2w and 4w at EL
				* p1_e3wks we ask about 4w and the rest we ask about 2w
				destring fine2w_e, force replace
				
				foreach y in fightsmlneigh fightbigneigh fightphys fightweapon fine policestation  {
					replace `y'2w_e = `y'4w_e/2 if p1_e3wks==1
				}
				 
			* Harmonize BL(4w) and EL (2w)
		 
				foreach y in fightsmlleader fightbigleader fightsmlpolice fightbigpolice fightsmlneigh fightbigneigh fightphys fightweapon fine policestation  {
					gen `y'_e = `y'2w_e
					gen `y'_b = `y'4w_b
				}
				
				gen policejail_e = policejail2w_e 
	  	
			* Policejail is not in the baseline survey. We generate empty variable
				* At endline we ask about policejail2w at p1_e7m, p1_e12m, p1_e13m p2_e2wks p2_e2w2w, p3_e2w p3_e5w
				* At endline we ask about policejail3m at p1_e7m, p1_e12m, p1_e13m
 
				gen policejail_b=.
				gen policejail3m_b=.

			* Policestation3m is not in the baseline survey. We generate empty variable
				gen policestation3m_b=.	
 
	foreach p in b e {	
	
		* Arrested since last survey	
			egen policestation2_`p'=	rowtotal (policestation_`p' policestation3m_`p'), m
			egen policejail2_`p'= rowtotal(policejail_`p' policejail3m_`p'), m

		* Variables 
			sum fightsmlleader_`p' fightbigleader_`p' fightsmlpolice_`p' fightbigpolice_`p' fightsmlneigh_`p' fightbigneigh_`p' fightphys_`p' fightweapon_`p'  fine_`p' policestation_`p' policestation2_`p' policejail_`p' policejail2_`p'			

		* Indicators
			foreach x of varlist fightsmlneigh_`p' fightbigneigh_`p' fightphys_`p' fightweapon_`p' fightsmlleader_`p' fightbigleader_`p' fightsmlpolice_`p' fightbigpolice_`p' fine_`p' policestation_`p' policestation2_`p' policejail_`p' policejail2_`p' {
				gen any_`x' = (`x'!=0) if `x'!=.
					la var any_`x' "Indicator for `x'"
			}
			
		* All disputes total
			egen disputes_all_`p' = rowtotal(fightsmlneigh_`p' fightbigneigh_`p' fightphys_`p' fightweapon_`p' fightsmlleader_`p' fightbigleader_`p' fightsmlpolice_`p' fightbigpolice_`p' fine_`p'), mi
				qui sum disputes_all_`p' if disputes_all_`p'!= 0, d
				qui replace disputes_all_`p' = r(p99) if disputes_all_`p'>r(p99) & !missing(disputes_all_`p')
				la var disputes_all_`p' "Index of all disputes and fights in the past 2 weeks"
			qui sum disputes_all_`p'
			qui gen disputes_all_z_`p' = (disputes_all_`p'-r(mean))/r(sd)
				la var disputes_all_z_`p' "Index of all disputes and fights in the past 2 weeks, Z"
	
			
			egen disputes_serious_all_`p' = rowtotal(fightbigneigh_`p' fightweapon_`p' fightbigleader_`p' fightbigpolice_`p' fine_`p'), mi
				qui sum disputes_serious_all_`p' if disputes_serious_all_`p'!= 0, d
				qui replace disputes_serious_all_`p' = r(p99) if disputes_serious_all_`p'>r(p99) & !missing(disputes_serious_all_`p')
				la var disputes_serious_all_`p' "Index of all serious disputes and fights in the past 2 weeks"
			
			gen any_dispute_`p' = (disputes_all_`p' !=0) if disputes_all_`p' !=.
				la var any_dispute_`p' "Indicator for any dispute or armed fight in past two weeks"
	
			gen any_serious_dispute_`p' = (disputes_serious_all_`p' !=0) if disputes_serious_all_`p' !=.
				la var any_serious_dispute_`p' "Indicator for any serious dispute or armed fight in past two weeks"
			
			bysort phase round: summ fightsmlneigh_`p' fightbigneigh_`p' fightphys_`p' fightweapon_`p' fightsmlleader_`p' fightbigleader_`p' fightsmlpolice_`p' fightbigpolice_`p' fine_`p' policestation_`p' policestation2_`p' policejail_`p' policejail2_`p' any_*_`p' disputes_*_`p'
 		
		* Dummy for arrested/jail
		
			gen arrested_`p' = (policestation2_`p' >0 & policestation2_`p'!=.) | (policejail2_`p'>0 & policejail2_`p'!=.) if policestation2_`p' !=.
				la var arrested_`p' "Arrested by the police or in jail"
	
		* Version of "serious disputes" with only high/low emphasis components
			egen disputes_serious_all_g1_`p' = rowtotal(fightbigneigh_`p' fightweapon_`p' fightbigpolice_`p'), mi
				qui sum disputes_serious_all_g1_`p' if disputes_serious_all_g1_`p'!= 0, d
				qui replace disputes_serious_all_g1_`p' = r(p99) if disputes_serious_all_g1_`p'>r(p99) & !missing(disputes_serious_all_g1_`p')
				la var disputes_serious_all_g1_`p' "Index of all serious disputes, emphasis greater than 1"
				
			egen disputes_serious_all_le1_`p' = rowtotal(fightbigleader_`p' fine_`p'), mi
				qui sum disputes_serious_all_le1_`p' if disputes_serious_all_le1_`p'!= 0, d
				qui replace disputes_serious_all_le1_`p' = r(p99) if disputes_serious_all_le1_`p'>r(p99) & !missing(disputes_serious_all_le1_`p')
				la var disputes_serious_all_le1_`p' "Index of all serious disputes, emphasis less than or equal to 1"
				
			egen disputes_serious_all_g15_`p' = rowtotal(fightweapon_`p' fightbigpolice_`p'), mi
				qui sum disputes_serious_all_g15_`p' if disputes_serious_all_g15_`p'!= 0, d
				qui replace disputes_serious_all_g15_`p' = r(p99) if disputes_serious_all_g15_`p'>r(p99) & !missing(disputes_serious_all_g15_`p')
				la var disputes_serious_all_g15_`p' "Index of all serious disputes, emphasis greater than 1.5"
				
			egen disputes_serious_all_le15_`p' = rowtotal(fightbigneigh_`p' fightbigleader_`p' fine_`p'), mi
				qui sum disputes_serious_all_le15_`p' if disputes_serious_all_le15_`p'!= 0, d
				qui replace disputes_serious_all_le15_`p' = r(p99) if disputes_serious_all_le15_`p'>r(p99) & !missing(disputes_serious_all_le15_`p')
				la var disputes_serious_all_le15_`p' "Index of all serious disputes, emphasis less than or equal to 1.5"
								
			egen disputes_serious_all_g2_`p' = rowtotal(fightweapon_`p' fightbigpolice_`p'), mi
				qui sum disputes_serious_all_g2_`p' if disputes_serious_all_g2_`p'!= 0, d
				qui replace disputes_serious_all_g2_`p' = r(p99) if disputes_serious_all_g2_`p'>r(p99) & !missing(disputes_serious_all_g2_`p')
				la var disputes_serious_all_g2_`p' "Index of all serious disputes, emphasis greater than 2"
				
			egen disputes_serious_all_le2_`p' = rowtotal(fightbigneigh_`p' fightbigleader_`p' fine_`p'), mi
				qui sum disputes_serious_all_le2_`p' if disputes_serious_all_le2_`p'!= 0, d
				qui replace disputes_serious_all_le2_`p' = r(p99) if disputes_serious_all_le2_`p'>r(p99) & !missing(disputes_serious_all_le2	_`p')
				la var disputes_serious_all_le2_`p' "Index of all serious disputes, emphasis less than or equal to 2"
				
		* Version of "arrested" with only high/low emphasis components
			gen arrested_g1_`p' = (policestation2_`p' >0 & policestation2_`p'!=.) | (policejail2_`p'>0 & policejail2_`p'!=.) if policestation2_`p' !=.
				la var arrested_g1_`p' "Arrested by the police or in jail, emphasis greater than 1"
			gen arrested_le1_`p' = .
				la var arrested_le1_`p' "Arrested by the police or in jail, emphasis less than or equal to 1"
				
			gen arrested_g15_`p' = (policestation2_`p' >0 & policestation2_`p'!=.) | (policejail2_`p'>0 & policejail2_`p'!=.) if policestation2_`p' !=.
				la var arrested_g15_`p' "Arrested by the police or in jail, emphasis greater than 1.5"
			gen arrested_le15_`p' = .
				la var arrested_le15_`p' "Arrested by the police or in jail, emphasis less than or equal to 1.5"
				
			gen arrested_g2_`p' = (policestation2_`p' >0 & policestation2_`p'!=.) if policestation2_`p' !=.
				la var arrested_g2_`p' "Arrested by the police or in jail, emphasis greater than 2"
			gen arrested_le2_`p' = (policejail2_`p'>0 & policejail2_`p'!=.) if policestation2_`p' !=.
				la var arrested_le2_`p' "Arrested by the police or in jail, emphasis less than or equal to 2"

	}
	
	
	
 
** POLITICAL **	
		
	// CONTRIBUTION TO PUBLIC GOODS (p1_e5m, p1_e12m)
		
		gen publicgoodcontr_e = (volroad6mx_e>0 | volwater6mx_e >0 |volbldgoth6mx_e>0 | volschl6mx_e>0 | vollatrine6mx_e>0 | voloth6mx_e>0 | volfuneral6mx_e>0) if p1_e5m==1 | p1_e12m==1
			la var publicgoodcontr_e "1 if contributed to public good provision"
		
		egen publicgoodcontrnumb_e = rowtotal (volroad6mx_e volwater6mx_e volbldgoth6mx_e volschl6mx_e vollatrine6mx_e voloth6mx_e volfuneral6mx_e  ) if p1_e5m==1  | p1_e12m==1
			la var publicgoodcontrnumb_e "Nb of times they contributed in public good provision in past 6m"
			

	// POLITICAL VIOLENCE (p2_e2w2w, p1_e12m p3_b)
		
		* 2 sets of questions: 
			* p1_e12m and p3_b p2_e2w2w p3_e5w
				sum pvhypdemstpaid_e pvhyppalpaid_e pvhyppalpaid200ld_e pvhypdemstpaidwcheat_e pvhyppalpaidwcheat_e pvhyppalpaid200ldwcheat_e if p1_e12m ==1
				sum pvhypdemstpaid_e pvhyppalpaid_e pvhyppalpaid200ld_e pvhypdemstpaidwcheat_e pvhyppalpaidwcheat_e pvhyppalpaid200ldwcheat_e if p2_e2w2w ==1
				sum pvhypdemstpaid_e pvhyppalpaid_e pvhyppalpaid200ld_e pvhypdemstpaidwcheat_e pvhyppalpaidwcheat_e pvhyppalpaid200ldwcheat_e if p3_e5w==1
				sum pvhypdemstpaid_b pvhyppalpaid_b pvhyppalpaid200ld_b pvhypdemstpaidwcheat_b pvhyppalpaidwcheat_b pvhyppalpaid200ldwcheat_b if p3==1
			
			* p2_e2w2w only
			 	sum pvtalkdemst_e pvtalkpal_e pvtalkdemstwcheat_e pvtalkpalwcheat_e  if p2_e2w2w==1
							
				* Rescale variables only  for p2_e2w2w
					gen pvtalkdemstdum_e = (pvtalkdemst_e!=4) if p2_e2w2w==1 & pvtalkdemst_e!=.
					gen pvtalkpaldum_e = (pvtalkpal_e!=4) if p2_e2w2w==1 & pvtalkpal_e!=.
					gen pvtalkdemstwcheatdum_e = (pvtalkdemstwcheat_e!=4) if p2_e2w2w==1 & pvtalkdemstwcheat_e!=.
					gen pvtalkpalwcheatdum_e = (pvtalkpalwcheat_e!=4) if p2_e2w2w==1 & pvtalkpalwcheat_e!=.
		
		* Construction Index
			egen politicalviol_e = rowtotal (pvhypdemstpaid_e  pvhyppalpaid_e pvhyppalpaid200ld_e pvhypdemstpaidwcheat_e  pvhyppalpaidwcheat_e pvhyppalpaid200ldwcheat_e), missing 
				la var politicalviol_e "Political Violence Index (0-6) add of 6 questions"
			
			gen politicalvioldum_e = (politicalviol_e!=0) 
				la var politicalvioldum_e "Political Violence Dummy"
				
			egen politicalviol_b = rowtotal (pvhypdemstpaid_b pvhyppalpaid_b pvhyppalpaid200ld_b pvhypdemstpaidwcheat_b pvhyppalpaidwcheat_b pvhyppalpaid200ldwcheat_b) if p3==1, missing 
				la var politicalviol_b "Political Violence Index"
			
			gen politicalvioldum_b = (politicalviol_b!=0) if p3==1
				la var politicalvioldum_b "Political Violence Dummy"
				
		* Counstruct index with only low/high emphasis outcomes 
			gen politicalviol_g1_e = .
				la var politicalviol_g1_e "Political Violence Index (0-6) add of 10 questions, emphasis greater than 1"
			egen politicalviol_le1_e = rowtotal (pvhypdemstpaid_e  pvhyppalpaid_e pvhyppalpaid200ld_e pvhypdemstpaidwcheat_e  pvhyppalpaidwcheat_e pvhyppalpaid200ldwcheat_e), missing 
				la var politicalviol_le1_e "Political Violence Index (0-6) add of 6 questions, emphasis less than or equal to 1"
				
			gen politicalviol_g15_e = .
				la var politicalviol_g15_e "Political Violence Index (0-6) add of 6 questions, emphasis greater than 1.5"
			egen politicalviol_le15_e = rowtotal (pvhypdemstpaid_e  pvhyppalpaid_e pvhyppalpaid200ld_e pvhypdemstpaidwcheat_e  pvhyppalpaidwcheat_e pvhyppalpaid200ldwcheat_e), missing 
				la var politicalviol_le15_e "Political Violence Index (0-6) add of 6 questions, emphasis less than or equal to 1.5"
				
			gen politicalviol_g2_e = .
				la var politicalviol_g2_e "Political Violence Index (0-6) add of 6 questions, emphasis greater than 2"
			egen politicalviol_le2_e = rowtotal (pvhypdemstpaid_e  pvhyppalpaid_e pvhyppalpaid200ld_e pvhypdemstpaidwcheat_e  pvhyppalpaidwcheat_e pvhyppalpaid200ldwcheat_e), missing 
				la var politicalviol_le2_e "Political Violence Index (0-6) add of 6 questions, emphasis less than or equal to 2"

	// COMMUNITY VIOLENCE (p1_e7m, p1_e13m, p2_e2w2w, p3_e5w)
	
		* All variables
			sum cvtalkdemstpc_e cvseedemstpc6m_e cvjoindemstpc6m_e cvhypdemstpc_e cvtalkdemstvi_e cvseedemstvi6m_e cvjoindemstvi6m_e cvhypdemstvi_e cvtalkvjrogue_e cvseevjrogue6m_e cvjoinvjrogue6m_e cvhypvjrogue_e cvtalkvjviolator_e cvseevjviolator6m_e cvjoinvjviolator6m_e cvhypvjviolator_e cvtalkvjgroup_e cvseevjgroup6m_e cvjoinvjgroup6m_e cvhypvjgroup_e 	
		
		* rescale talking variables
		foreach v in demstpc demstvi vjrogue vjviolator vjgroup {
			local lab: var lab cvtalk`v'_e
			gen cvtalk`v'_resc_e = cvtalk`v'_e -1
			la var cvtalk`v'_resc_e "`lab'"
		}
		* Variables in the indes
			sum cvjoindemstpc6m_e  cvhypdemstpc_e cvjoindemstvi6m_e cvhypdemstvi_e cvjoinvjrogue6m_e cvhypvjrogue_e cvjoinvjviolator6m_e cvhypvjviolator_e cvjoinvjgroup6m_e cvhypvjgroup_e
		
		* Impute 0 for joining if did not have the opportunity
		
		foreach x in demstpc6m_e demstvi6m_e vjrogue6m_e vjviolator6m_e vjgroup6m_e {
			replace cvjoin`x' = 0 if cvjoin`x' == . & cvsee`x'==0
		}

		* Indexes
			egen communityviolence_e = rowtotal (cvjoindemstpc6m_e  cvhypdemstpc_e cvjoindemstvi6m_e cvhypdemstvi_e cvjoinvjrogue6m_e cvhypvjrogue_e cvjoinvjviolator6m_e cvhypvjviolator_e cvjoinvjgroup6m_e cvhypvjgroup_e) if p1_e7m==1 | p2_e2w2w==1 |p1_e13m==1 |p3_e5w==1, missing
				la var communityviolence_e "Community Violence Index"
		
			gen communityviolencedum_e = (communityviolence_e!=0) if p1_e7m==1 | p2_e2w2w==1 | p1_e13m==1 |p3_e5w==1
				la var communityviolencedum_e "Community Violence Dummy"
			
			egen commvioltalk_e = rowtotal (cvtalkdemstvi_resc_e cvtalkvjrogue_resc_e cvtalkvjviolator_resc_e cvtalkvjgroup_resc_e) if p1_e7m==1 | p2_e2w2w==1 |p1_e13m==1 |p3_e5w==1| p2_e13m == 1| p3_e13m == 1, missing
				la var commvioltalk_e "Talking about community violence index"
			egen commviolsee_e = rowtotal (cvseedemstvi6m_e cvseevjrogue6m_e cvseevjviolator6m_e cvseevjgroup6m_e) if p1_e7m==1 | p2_e2w2w==1 |p1_e13m==1 |p3_e5w==1| p2_e13m == 1| p3_e13m == 1, missing
				la var commviolsee_e "Awareness about community violence index"
			egen commvioljoin_e = rowtotal (cvjoindemstvi6m_e cvjoinvjrogue6m_e cvjoinvjviolator6m_e cvjoinvjgroup6m_e) if p1_e7m==1 | p2_e2w2w==1 |p1_e13m==1 |p3_e5w==1| p2_e13m == 1| p3_e13m == 1, missing
				la var commvioljoin_e "Participation in community violence index"
			egen commviolhyp_e = rowtotal (cvhypdemstvi_e cvhypvjrogue_e cvhypvjviolator_e cvhypvjgroup_e) if p1_e7m==1 | p2_e2w2w==1 |p1_e13m==1 |p3_e5w==1| p2_e13m == 1| p3_e13m == 1, missing
				la var commviolhyp_e "Hypothetical participation in community violence index"
				
	// DOMESTIC VIOLENCE
	
		foreach v in maccuse mthreat minsult mhit {
			local lab: var lab `v'_e
			gen `v'_resc_e = `v'_e * (-1) + 4
			la var `v'_resc_e "`lab' (0-3) ADD BAD"
		}
		
		egen domabuse_e = rowtotal(maccuse_resc_e mthreat_resc_e minsult_resc_e mhit_resc_e), m
			la var domabuse_e "Index of domestic verbal abuse (0-12)"
			
		qui sum domabuse_e, d
		qui gen domabuse_z_e = (domabuse_e-r(mean))/r(sd)
		local label: var label domabuse_e
		label var domabuse_z_e "Z: `label'"
			
		egen verbalabuse_e = rowtotal (maccuse_resc_e mthreat_resc_e minsult_resc_e), m
			la var verbalabuse_e "Index of domestic verbal abuse (0-9)"
			
		foreach v in maccuse mthreat minsult mhit {
			local lab: var lab `v'_e
			gen `v'_dum1_e = (`v'_resc_e >= 1) if !missing(`v'_resc_e)
				la var `v'_dum1_e "At least rarely: `lab'"
			gen `v'_dum2_e = (`v'_resc_e >= 2) if !missing(`v'_resc_e)
				la var `v'_dum2_e "At least sometimes: `lab'"
		}

		egen verbalabuse_dum1_e = rowtotal (maccuse_dum1_e mthreat_dum1_e minsult_dum1_e), m
			la var verbalabuse_dum1_e "Index of domestic verbal abuse (0-3), based on dum1s"
		egen verbalabuse_dum2_e = rowtotal (maccuse_dum2_e mthreat_dum2_e minsult_dum2_e), m
			la var verbalabuse_dum2_e "Index of domestic verbal abuse (0-3), based on dum2s"
					

			
	// PATRON CLIENT RELATIONSHIPS  (p1_e7m, p3_b, p2_b, p1_e12m, p2_e2w2w, p3_e5w)
		
		tab1  ptrnjob_e  ptrnbiz_e ptrnfood_e ptrnschl_e ptrnhsing_e ptrncmder_e ptrnblkmkt_e ptrndrugsell_e ptrn4wamt_e  ptrn4wamtunit_e ptrneveramt_e ptrneveramtunit_e
		sum   ptrnjob_e  ptrnbiz_e ptrnfood_e ptrnschl_e ptrnhsing_e ptrncmder_e ptrnblkmkt_e ptrndrugsell_e ptrn4wamt_e  ptrn4wamtunit_e ptrneveramt_e ptrneveramtunit_e
		 
		* Construct Dummies
		gen patrondum_e = (ptrnjob_e ==1  | ptrnbiz_e  ==1  |ptrnfood_e ==1  | ptrnschl_e ==1  | ptrnhsing_e ==1) if p1_e5m ==1 | p2_e2w2w ==1 | p1_e12m==1 | p1_e7m ==1 |p3_e5w==1 | p2_e12m==1
			la var patrondum_e "PC: has a patron"
			
		gen patronbaddum_e = (patrondum_e ==1 & (ptrncmder_e==1 | ptrnblkmkt_e==1 | ptrndrugsell_e==1) ) if p1_e5m ==1 | p2_e2w2w ==1 | p1_e12m==1 | p1_e7m ==1 |p3_e5w==1 | p2_e12m==1
			la var patronbaddum_e "PC: has a patron involved in drugs black deed commander"	

		gen patrondum_b = (ptrnjob_b  ==1  | ptrnbiz_b   ==1  |ptrnfood_b  ==1  | ptrnschl_b ==1  | ptrnhsing_b ==1) if p2==1 | p3==1
			la var patrondum_b "PC: has a patron"
			
		gen patronbaddum_b = (patrondum_b ==1 & (ptrncmder_b==1 | ptrnblkmkt_b==1 | ptrndrugsell_b==1) ) if p2==1 | p3==1
			la var patronbaddum_b "PC: has a patron involved in drugs black deed commander"	

		egen patronlvl_e = rowtotal(ptrnjob_e ptrnbiz_e ptrnfood_e ptrnschl_e  ptrnhsing_e) if p1_e5m ==1 | p2_e2w2w ==1 | p1_e12m==1 | p1_e7m ==1 |p3_e5w==1 | p2_e12m==1
			qui sum patronlvl_e
			qui replace patronlvl_e = (patronlvl_e-r(mean))/r(sd)
			la var patronlvl_e "PC: total patron support, z"
		
		* 3 people answered the value questions but said that they don't have patrons we replace by missing
			replace ptrn4wamtusd_e=. if patrondum_e==0
			replace ptrneveramtusd_e=. if patrondum_e==0
			
			replace ptrn4wamtusd_e = 0 if patrondum_e==0
			replace ptrneveramtusd_e = 0 if patrondum_e==0
	
** PEER QUALITY **	
	
	// PEER QUALITY INDEX
		
		* Endline  (p2_e2w and p1_e7m, p1_e13m, p3_e2w)
	 		  
			gen peerquality_e = 0 if p2_e2wks==1 | p1_e7m==1 | p1_e13m==1 | p3_e2w==1 | p3_e13m==1 | p2_e13m==1
				la var peerquality_e "Peer Quality Index (-10 10) -1 if 1 to neg question and +1 if 1 to pos question"
			
			* Positive
			foreach x in peerschool_e peercommmtg_e peerchurch_e peerwork_e peerbusiness_e peersave_e peertrust_e peershare_e peercheer_e peerguard_e { 
				replace peerquality_e = peerquality_e + 1 if `x'==1
			}	
	 
			* Negative
			foreach x in peerbeg_e peerdrunk_e peerdrugs_e peerpickpocket_e peerburglary_e  peerrobbers_e peergamble_e peerexcom_e peercomdr_e peersmallpal_e peerbigpal_e { 
				replace peerquality_e = peerquality_e - 1 if `x'==1
			}	
			
			* Create correct-pointing variable for table *
			foreach x in peerbeg peerdrunk peerdrugs peerpickpocket peerburglary  peerrobbers peergamble peerexcom peercomdr peersmallpal peerbigpal { 
			gen `x'_resc_e = -`x'_e + 1
			}
					
		* Baseline (p2_b and p1_b)
	  
			gen peerquality_b = 0 if p2==1 | p1==1
					
			* PHASE 2 
			
				* Positive
				foreach x in peerschool_b peercommmtg_b peerchurch_b peerwork_b peerbusiness_b peersave_b peertrust_b peershare_b peercheer_b peerguard_b { 
					replace peerquality_b = peerquality_b +1 if `x'==1 & p2 ==1
				}	
		 
				* Negative
				foreach x in peerbeg_b peerdrunk_b peerdrugs_b peerpickpocket_b peerburglary_b  peerrobbers_b peergamble_b peerexcom_b peercomdr_b peersmallpal_b peerbigpal_b { 
					replace peerquality_b = peerquality_b - 1 if `x'==1 & p2 ==1
				}	
			
			* PHASE 1 
			
				* In phase 1 Baseline, slightly different version. 
					* peerrobbers_b is not in the p1_b
					* peeradvice is in p1_b only
					* peerpalava_b is in p1 and in p2 we have 2 questions: peerbigpal_b and  peersmallpal_b
				* In phase 1, there are lots of missing values. 
				mdesc  peerschool_b peercommmtg_b peerchurch_b peerwork_b peerbeg_b peerbusiness_b peerdrunk_b peerdrugs_b peersave_b peertrust_b peerpickpocket_b peerburglary_b   peergamble_b peerexcom_b peercomdr_b peershare_b  peerpalava_b peercheer_b peerguard_b peeradvice_b if surveyed_p1_r1_b==1
				tab1 peerschool_b peercommmtg_b peerchurch_b peerwork_b peerbeg_b peerbusiness_b peerdrunk_b peerdrugs_b peersave_b peertrust_b peerpickpocket_b peerburglary_b   peergamble_b peerexcom_b peercomdr_b peershare_b  peerpalava_b peercheer_b peerguard_b peeradvice_b if surveyed_p1_r1_b==1, mi
			
				* Count missing values
					gen peer_missing_b = 0 if p1 ==1
					foreach x in peerschool_b peercommmtg_b peerchurch_b peerwork_b peerbeg_b peerbusiness_b peerdrunk_b peerdrugs_b peersave_b peertrust_b peerpickpocket_b peerburglary_b   peergamble_b peerexcom_b peercomdr_b peershare_b  peerpalava_b peercheer_b peerguard_b peeradvice_b { 
						replace peer_missing_b = peer_missing_b +1 if `x'==. & p1 ==1
					}	
					ta peer_missing_b if surveyed_p1_r1_b==1
			
				* Positive
				foreach x in peerschool_b peercommmtg_b peerchurch_b peerwork_b peerbusiness_b peersave_b peertrust_b peershare_b peercheer_b peerguard_b peeradvice_b{ 
					replace peerquality_b = peerquality_b +1 if `x'==1 & p1 ==1
				}	
		 
				* Negative
				foreach x in peerbeg_b peerdrunk_b peerdrugs_b peerpickpocket_b peerburglary_b  peergamble_b peerexcom_b peercomdr_b peerpalava_b { 
					replace peerquality_b = peerquality_b - 1 if `x'==1 & p1 ==1
				}	
		* Baseline (p3_b)
		sum peerquality_b if phase == 1 | phase == 2, d
  
		replace peerquality_b = r(p50) if p3==1		
		
		sum peerquality_b if surveyed_p2_r1_b==1, d
		gen peerqualitydum_b = (peerquality_b>=r(p50)) if p2==1
		
		sum peerquality_b if surveyed_p1_r1_b==1, d
		replace peerqualitydum_b = (peerquality_b>=r(p50)) if p1==1
 
	// CONNECTION TO COMMANDERS
	
		* ENDLINE (p1_e7m,  p1_e13m)
		 
			* Cleaning for talkcomm_e
				replace talkcomm_e=2011-1994 if talkcomm_e ==1994 & p1_e7m
				replace talkcomm_e=2011-1996 if talkcomm_e ==1996 & p1_e7m
				replace talkcomm_e=2011-1999 if talkcomm_e ==1999 & p1_e7m
				replace talkcomm_e=2011-2003 if talkcomm_e ==2003 & p1_e7m
				replace talkcomm_e=2011-2004 if talkcomm_e ==2004 & p1_e7m
				replace talkcomm_e=2011-2005 if talkcomm_e ==2005 & p1_e7m
			 
			* Replace missing by zero for the skip pattern
				replace fightwarunit_e = 0 if fexcoms_e==1 
				 
			* Look at the variables	 
				tab1 peercomdr_e fexcoms_e fightwarunit_e friendspeakwar_e  relcomm_e jobcomm_e repcomm_e talkcomm_e talkcommunit_e 
				d peercomdr_e fexcoms_e fightwarunit_e friendspeakwar_e  relcomm_e jobcomm_e repcomm_e talkcomm_e talkcommunit_e 
			
			* Dummy
				gen excomfriends_e = (fexcoms_e!=1 & fexcoms_e!=.d) if fexcoms_e!=. 
				replace excomfriends_e =1 if friendspeakwar_e==3 & fexcoms_e==.d
					la var excomfriends_e "1 if is friend with at least one ex combattant"
				
				* This is 0 if they don't have friends. 
				gen excomfriendstalkwar_e = (friendspeakwar_e!=4) if  friendspeakwar_e!=. & friendspeakwar_e!=.d
				replace excomfriendstalkwar_e =0 if fexcoms_e==1
					la var excomfriendstalkwar_e "1 if is friend with ex combattant"
			  
				egen rel_commanders_e = rowtotal(peercomdr_e relcomm_e jobcomm_e repcomm_e) 
					qui sum rel_commanders_e
					qui replace rel_commanders_e = (rel_commanders_e-r(mean))/r(sd)
					la var rel_commanders_e "Index of close relationships with commanders, Z"
			
		* BASELINE (p1_b, p2_b, p3_b)
		
			* Cleaning for talkcomm_b
				replace talkcomm_b=2011-2004 if talkcomm_b ==2004 & p2==1
				replace talkcomm_b=2011-2006 if talkcomm_b ==2006 & p2==1
	 
			* Replace missing by zero for the skip pattern
				replace fightwarunit_b = 0 if fexcoms_b==1 & (p2==1 | p3==1)
		 
			* in p3 and p2, same version as in endline. 
				* In p1 we only have relcomm_b
				tab1 relcomm_b  if surveyed_p1_r1_b ==1
				tab1 peercomdr_b fexcoms_b fightwarunit_b friendspeakwar_b relcomm_b jobcomm_b repcomm_b talkcomm_b talkcommunit_b if surveyed_p2_r1_b ==1
				tab1 peercomdr_b fexcoms_b fightwarunit_b friendspeakwar_b relcomm_b jobcomm_b repcomm_b talkcomm_b talkcommunit_b if p3 ==1
	  
			* Dummy
				gen excomfriends_b = (fexcoms_b!=1 & fexcoms_b!=.d) if (p2==1 | p3 ==1) & fexcoms_b!=.
				replace excomfriends_b =1 if friendspeakwar_b==2 & fexcoms_b==.d
				replace excomfriends_b =1 if friendspeakwar_b==2 & fexcoms_b==.
					la var excomfriends_b "1 if is friend with at least one ex combattant"
				
			* This is 0 if they don't have friends. 
				gen excomfriendstalkwar_b = (friendspeakwar_b!=4) if (p2==1 | p3 ==1) & friendspeakwar_b!=. & friendspeakwar_b!=.d
				replace excomfriendstalkwar_b =0 if fexcoms_b==1
					la var excomfriendstalkwar_b "1 if is friend with ex combattant"
			  
				egen rel_commanders_b = rowtotal(peercomdr_b relcomm_b jobcomm_b repcomm_b) if p1 ==1 | p2 ==1 | p3 ==1
					la var rel_commanders_b "Index of close relationships with commanders"
	
		* INDEX OF WAR EXPERIENCE
			egen warexper_b = rowtotal(bullets_b attackcutlass_b beat_b kill_b battles_b beating_b battleinj_b uviol_b regret_b thoughtdie_b refugee_b displaced_b), m
				la var warexper_b "Sum of 12 dummies for various war experiences"
				
	// FAMILY SUPPORT
	
		foreach x in famseeoften famconcern famadvise famhelp {
					gen `x'_resc_e = `x'_e * (-1) + 4
					local lab: var lab `x'_e
					la var `x'_resc_e "`lab' (0-3) ADD MORE SUPPORT"
				}
			
		egen famsupportindex_e=rowtotal(famseeoften_resc_e famconcern_resc_e famadvise_resc_e famhelp_resc_e), m
			qui sum famsupportindex_e
			replace famsupportindex_e = (famsupportindex_e-r(mean))/r(sd)
			la var famsupportindex_e "Family: Family Support Index, Z"
	
		
	// GROUP LEADER INDEX

		* recode startgroup_e
		gen startgroup_resc_e = 1 if startgroup_e == "Y" 
		replace startgroup_resc_e = 0 if startgroup_e == "N" 
		
		egen groupleadindex_e = rowtotal(leader_e bigman_e groupcommleader_e startgroup_resc_e),m 
			qui sum groupleadindex_e
			qui replace groupleadindex_e = (groupleadindex_e-r(mean))/r(sd)
			la var groupleadindex_e "Group Leader Index, Z-score"
	
	// TRUST INDEX
	
		foreach x in trustrelatives trusttleader trustngos trustipal {
				gen `x'_resc_e = 0 if `x'_e == "1-Not at all"
				replace `x'_resc_e = 1 if `x'_e == "2-Just a little"
				replace `x'_resc_e = 2 if `x'_e == "3-Somewhat"
				replace `x'_resc_e = 3 if `x'_e == "4-A lot"
				
				local lab: var lab `x'_e
				la var `x'_resc_e "`lab' (0-3)"
			}
		
	egen trustindex_e=rowtotal(trustrelatives_resc_e trusttleader_resc_e trustngos_resc_e trustipal_resc_e), m
	qui sum trustindex_e
	qui replace trustindex_e = (trustindex_e-r(mean))/r(sd)
	la var trustindex_e "Trust Index, z-score"

	
	** ATITUDE TOWARDS VIOLENCE **
 
	// Norms on Violence (7m and 2w2w, 13m, p3_e5w)
	
		sum nvstrangerrob_e nvowetakesthg_e nvknowncriminal_e nvstorekeeperpunish_e nvkillstorekeeperpunish_e nvbeatwoman_e nvdestroyproperty_e nvstealfriendsgirl_e nvcorruptleaderbeaten_e nvbeatwife_e nvgirlrape_e
		d nvstrangerrob_e nvowetakesthg_e nvknowncriminal_e nvstorekeeperpunish_e nvkillstorekeeperpunish_e nvbeatwoman_e nvdestroyproperty_e nvstealfriendsgirl_e nvcorruptleaderbeaten_e nvbeatwife_e nvgirlrape_e
		tab1 nvstrangerrob_e nvowetakesthg_e nvknowncriminal_e nvstorekeeperpunish_e nvkillstorekeeperpunish_e nvbeatwoman_e nvdestroyproperty_e nvstealfriendsgirl_e nvcorruptleaderbeaten_e nvbeatwife_e nvgirlrape_e
		
		* Rescale to be additive more tolerant towards violence
			foreach var in nvstorekeeperpunish nvkillstorekeeperpunish {
				gen `var'_resc_e = (`var'_e*-1)+1
				local lab: var lab `var'_e
				la var `var'_resc_`p' "Rescaled: `lab'"
			}

		sum nvstrangerrob_e nvowetakesthg_e nvknowncriminal_e nvstorekeeperpunish_resc_e nvkillstorekeeperpunish_resc_e nvbeatwoman_e nvdestroyproperty_e nvstealfriendsgirl_e nvcorruptleaderbeaten_e nvbeatwife_e nvgirlrape_e
		d nvstrangerrob_e nvowetakesthg_e nvknowncriminal_e nvstorekeeperpunish_e nvkillstorekeeperpunish_e nvbeatwoman_e nvdestroyproperty_e nvstealfriendsgirl_e nvcorruptleaderbeaten_e nvbeatwife_e nvgirlrape_e
	 
		egen attviolence_e = rowtotal (nvstrangerrob_e nvowetakesthg_e nvknowncriminal_e nvstorekeeperpunish_resc_e nvkillstorekeeperpunish_resc_e nvbeatwoman_e nvdestroyproperty_e nvstealfriendsgirl_e nvcorruptleaderbeaten_e nvbeatwife_e nvgirlrape_e), missing
			la var attviolence_e "Attitude towards the use of violence to solve pbs (0-11) Additive Index of 11 questions"
			
		* Create version of violence index only using high/low emphasis components
		egen attviolence_g1_e = rowtotal (nvstealfriendsgirl_e nvgirlrape_e), missing
			la var attviolence_g1_e "Attitude towards violence, emphasis greater than 1"
		egen attviolence_le1_e = rowtotal (nvstrangerrob_e nvowetakesthg_e nvknowncriminal_e nvstorekeeperpunish_resc_e nvkillstorekeeperpunish_resc_e nvbeatwoman_e nvdestroyproperty_e nvcorruptleaderbeaten_e nvbeatwife_e), missing
			la var attviolence_le1_e "Attitude towards violence, emphasis less than or equal to 1"
			
		gen attviolence_g15_e = .
			la var attviolence_g15_e "Attitude towards violence, emphasis greater than 1.5"
		egen attviolence_le15_e = rowtotal (nvstealfriendsgirl_e nvgirlrape_e nvstrangerrob_e nvowetakesthg_e nvknowncriminal_e nvstorekeeperpunish_resc_e nvkillstorekeeperpunish_resc_e nvbeatwoman_e nvdestroyproperty_e nvcorruptleaderbeaten_e nvbeatwife_e), missing
			la var attviolence_le15_e "Attitude towards violence, emphasis less than or equal to 1.5"
			
		gen attviolence_g2_e = .
			la var attviolence_g2_e "Attitude towards violence, emphasis greater than 2"
		egen attviolence_le2_e = rowtotal (nvstealfriendsgirl_e nvgirlrape_e nvstrangerrob_e nvowetakesthg_e nvknowncriminal_e nvstorekeeperpunish_resc_e nvkillstorekeeperpunish_resc_e nvbeatwoman_e nvdestroyproperty_e nvcorruptleaderbeaten_e nvbeatwife_e), missing
			la var attviolence_le2_e "Attitude towards violence, emphasis less than or equal to 2"
	 
		* shorten name *
		gen nvkillstore_resc_e =  nvkillstorekeeperpunish_resc_e
	 
	// Norms on Criminality  (7m and 2w2w, 13m, p3_e5w)
		
		sum attstchinamanbeat_e attstblackmoney_e  attstnightops_e attsttaxiwallet_e attstmoneydroptake_e attstfamilylec_e attstmoneybagtake_e attstmoneyhangtake_e attstroomvaluablestake_e attselfdrugsell_e attstknownindiv_e attstifreturn_e
		tab1 attstchinamanbeat_e attstblackmoney_e  attstnightops_e attsttaxiwallet_e attstmoneydroptake_e attstfamilylec_e attstmoneybagtake_e attstmoneyhangtake_e attstroomvaluablestake_e attselfdrugsell_e attstknownindiv_e attstifreturn_e
		d attstchinamanbeat_e attstblackmoney_e  attstnightops_e attsttaxiwallet_e attstmoneydroptake_e attstfamilylec_e attstmoneybagtake_e attstmoneyhangtake_e attstroomvaluablestake_e attselfdrugsell_e attstknownindiv_e attstifreturn_e
	
		* Rescal to be additive more tolerant towards violence
			foreach x in attstnightops {
				gen `x'_resc_e = (`x'_e*-1)+1
				local lab: var lab `x'_e
				la var `x'_resc_`p' "Rescaled: `lab'"
			}
 
		sum attstchinamanbeat_e attstblackmoney_e  attstnightops_resc_e attsttaxiwallet_e attstmoneydroptake_e attstfamilylec_e attstmoneybagtake_e attstmoneyhangtake_e attstroomvaluablestake_e attselfdrugsell_e attstknownindiv_e attstifreturn_e
		
		egen attcriminality_e = rowtotal (attstchinamanbeat_e attstblackmoney_e  attstnightops_resc_e attsttaxiwallet_e attstmoneydroptake_e attstfamilylec_e attstmoneybagtake_e attstmoneyhangtake_e attstroomvaluablestake_e attselfdrugsell_e attstknownindiv_e attstifreturn_e), missing
			la var attcriminality_e "Attitude towards criminality to make money (0-12) Additive index of 12 survey questions"
		
		* Create version of criminality index only using high/low emphasis components
		egen attcriminality_g1_e = rowtotal (attstblackmoney_e  attstnightops_resc_e attstmoneydroptake_e attstroomvaluablestake_e attselfdrugsell_e attstknownindiv_e), missing
			la var attcriminality_g1_e "Attitude toward criminality, emphasis greater than 1"
		egen attcriminality_le1_e = rowtotal (attstchinamanbeat_e attstfamilylec_e attsttaxiwallet_e attstmoneybagtake_e attstmoneyhangtake_e attstifreturn_e), missing
			la var attcriminality_le1_e "Attitude toward criminality, emphasis less than or equal to 1"
			
		egen attcriminality_g15_e = rowtotal (attstnightops_resc_e attstmoneydroptake_e attstroomvaluablestake_e attselfdrugsell_e attstknownindiv_e), missing
			la var attcriminality_g15_e "Attitude toward criminality, emphasis greater than 1.5"
		egen attcriminality_le15_e = rowtotal (attstblackmoney_e attstchinamanbeat_e attstfamilylec_e attsttaxiwallet_e attstmoneybagtake_e attstmoneyhangtake_e attstifreturn_e), missing
			la var attcriminality_le15_e "Attitude toward criminality, emphasis less than or equal to 1.5"

		egen attcriminality_g2_e = rowtotal (attselfdrugsell_e), missing
			la var attcriminality_g2_e "Attitude toward criminality, emphasis greater than 2"
		egen attcriminality_le2_e = rowtotal (attstblackmoney_e attstchinamanbeat_e attstnightops_resc_e attstmoneydroptake_e attstroomvaluablestake_e attstfamilylec_e attsttaxiwallet_e attstmoneybagtake_e attstmoneyhangtake_e attstifreturn_e attstknownindiv_e), missing
			la var attcriminality_le2_e "Attitude toward criminality, emphasis less than or equal to 2"
		
		
		
	/* Overall Index of Attitudes towards violence */
	foreach p in e {
		foreach v in attcriminality attviolence politicalviol {
			qui sum `v'_`p'
			qui gen `v'std_`p' = (`v'_`p' - r(mean))/r(sd)
			la var `v'std_`p' "`: var la `v'_`p''"
		}
		egen violatt_`p' = rowmean(attcriminalitystd_`p' attviolencestd_`p' politicalviolstd_`p')
			qui sum violatt_`p'
			qui replace violatt_`p' = (violatt_`p' - r(mean))/r(sd)
			la var violatt_`p' "Index of attitudes toward violence and criminality"
			
		* Version of index with only high and low emphasis components
		foreach x in g1 g15 g2 le1 le15 le2 {
			foreach v in attcriminality attviolence politicalviol {
				qui sum `v'_`x'_`p'
				qui gen `v'std`x'_`p' = (`v'_`x'_`p' - r(mean))/r(sd)
				la var `v'std`x'_`p' "`: var la `v'_`x'_`p''"
			}
			egen violatt_`x'_`p' = rowmean(attcriminalitystd`x'_`p' attviolencestd`x'_`p' politicalviolstd`x'_`p')
				qui sum violatt_`x'_`p'
				qui replace violatt_`x'_`p' = (violatt_`x'_`p' - r(mean))/r(sd)
				la var violatt_`p' "Index of attitudes toward violence and criminality, only emphasis `x'"
		}
	}

** PLANNING **	

	// Mazes	
		* Endline p1_e5m p1_e7m p2_e2wks p2_e2w
		* BAseline p3_b p2_b p1_b 
		 
		foreach p in b e {
			gen maze3firsttouch_`p' = g3m3asec_`p'
				la var maze3firsttouch_`p' "Maze: Time to first touch M3"
			
			egen maze3firsttouchstd_`p' =std(maze3firsttouch_`p')

			gen maze1backtrack_`p' = g3m1c_`p'
				la var maze1backtrack_`p' "Maze: Nb of backtracks  M1"
			
			gen maze2backtrack_`p' = g3m2c_`p'
				la var maze2backtrack_`p' "Maze: Nb of backtracks  M2"
			
			gen maze3backtrack_`p' = g3m3c_`p'
				la var maze3backtrack_`p' "Maze: Nb of backtracks  M3"
			
			egen maze123backtrack_`p' = rowtotal(g3m1c_`p' g3m2c_`p' g3m3c_`p')
			replace maze123backtrack_`p' = . if g3m1c_`p' ==. & g3m2c_`p'==. & g3m3c_`p'==.
				la var maze123backtrack_`p' "Maze: Nb of backtracks  M1 M2 M3"
				
			foreach var in maze123backtrack maze1backtrack maze2backtrack maze3backtrack {
				egen `var'std_`p' =std(`var'_`p')
			}	
		}	 
	
	
** DRUGS AND ALCOHOL ** 

	// HARMONIZING ACROSS SURVEY 
	
		// P1 Baseline only we asked what do you smoke cigarette or marijuana. In subsequent version we asked do you smoke grass? We populate the latter one. 
			* In p1 thre is an incorrect skip from the previous question which is "Do your friend smoke?" If they said no, they skipped the drug grass self question. 
			
			replace druggrassself_b = 1 if (druggrassselfmarijuana_b==2 |druggrassselfmarijuana_b==3) & p1==1
			replace druggrassself_b = 0 if druggrassselfmarijuana_b==1  & p1==1
			replace druggrassself_b = .d if druggrassselfmarijuana_b == .d
			
			* In p1 we asked about days and not time
			
			replace drinkbooze7d_b = drinkbooze7ddys_b if p1==1
			
			* Issue with p1_baseline wrong skip pattern for grassever
			replace druggrassself_b = 0 if druggrassself_b==. & p1 ==1
			replace drugntgrss7d_e  = 0 if drugntgrss7d_e ==. & p1 ==1
			replace druggrass7d_b = 0 if druggrass7d_b==. & p1 ==1
			replace drugntgrss7d_b = 0 if drugntgrss7d_b ==. & p1==1
		
		// P2 Baseline. We asked about gin and beer separately while in other survey we ask about alcohol in general. We populate the alochol variables here. 
		
			replace drinkboozeself_b = 1 if (drinkbeerwineself_b==1 | drinkginself_b==1) & p2==1
			replace drinkboozeself_b = 0 if (drinkbeerwineself_b==0 & drinkginself_b==0) & p2==1
		
			egen temp = rowmax(drinkbeerwine7ddys_b  drinkgin7ddys_b) 
			replace drinkbooze7ddys_b = temp if  p2==1
			drop temp 
			
			replace drinkbooze7d_b= drinkbooze7ddys_b if p2==1
		 
		// P1 3wks Endline we asked tablet and hard drugs separately, we combine them here. 

			replace drugntgrssself_e = 1 if (drugtablet_e ==1 | drughard_e ==1) & p1_e3wks==1
			replace drugntgrssself_e = 0 if (drugtablet_e ==0 & drughard_e ==0) & p1_e3wks==1
	
			egen temp = rowmax (drugtablet4wx_e drughard4wx_e)
			gen drugntgrss4wx_e =temp if p1_e3wks==1
			drop temp
	
		// In p1_3wks and p2_b we asked about the last 4 weeks not the last 7 days.
			
			replace drugntgrss7d_e = drugntgrss4wx_e/4 if p1_e3wks==1
			replace drugntgrss7d_b = drugntgrss4wx_b/4 if p2==1
				
		// P1 3wks Endline we asked how many days did you drink and not how many drinks
				
			replace drinkbooze7d_e = drinkbooze7ddys_e if p1_e3wks==1
		
		// IN ALL SURVEY, WE REPLACE MISSING BY ZERO WHEN IT IS THE RESULT OF A SKIP
		
			replace drinkbooze7d_e = 0 if drinkboozeself_e== 0 & drinkbooze7d_e==. & p1_e3wks==1
			replace druggrass7d_e = 0 if druggrassself_e== 0 & druggrass7d_e==. & p1_e3wks==1
			replace drugntgrss7d_e = 0 if drugntgrssself_e== 0 & drugntgrss7d_e==. & (p1_e5m==1 | p1_e12m ==1 | p2_e2wks==1 |p1_e7m==1 |p1_e13m==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1)
			replace drugntgrss7d_e = 0 if drugntgrssself_e== 0 & drugntgrss7d_e==. & (p2_e2w2w==1 | p3_e2w==1 | p3_e5w==1)
			replace drugntgrssprev7d_e = 0 if drugntgrssself_e == 0 & drugntgrssprev7d_e==. & (p1_e5m ==1 | p1_e7m ==1 | p1_e12m ==1 | p1_e13m==1 |p2_e2wks==1 | p2_e2w2w==1| p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1)
			  
			replace drinkbooze7d_b = 0 if drinkboozeself_b == 0 & drinkbooze7d_b==. & p1==1	 
			replace drinkbooze7d_b = 0 if drinkboozeself_b == 0 & drinkbooze7d_b==. & p2==1	 
			replace druggrass7d_b = 0 if druggrassself_b == 0 & druggrass7d_b==. & p2==1	 
			replace drugntgrss7d_b = 0 if drugntgrssself_b == 0 & drugntgrss7d_b==. & p2==1	 
			replace drugntgrss7d_b = 0 if drugntgrssself_b == 0 & drugntgrss7d_b==. & p3==1	 
			replace drugntgrssprev7d_b = 0 if drugntgrssself_b == 0 & drugntgrssprev7d_b==. & p3==1	 
	

		foreach p in b e {
		
		// ALCOHOL
			gen drinkboozeever_`p' = drinkboozeself_`p'
				la var drinkboozeever_`p' "Indicator for usually drinks"
			
			gen drinkboozedailyuser_`p' = (drinkbooze7d_`p'>6) if drinkbooze7d_`p'!=.
				la var drinkboozedailyuser_`p' "Indicator for drinks booze daily"
		
		// GRASS AND HARD DRUGS CONSUMPTION
		
			gen grassever_`p' = 	druggrassself_`p'
				la var grassever_`p' "Indicator for usually smokes grass"
				
			gen grassdailyuser_`p' = 	(druggrass7d_`p'>6) if druggrass7d_`p'!=.
				la var grassdailyuser_`p' "Indicator for smokes Grass Daily"
				
			gen harddrugsever_`p' = drugntgrssself_`p'
				la var harddrugsever_`p' "Indicator for usually Takes hard drugs"
			
			gen harddrugsdailyuser_`p' = (drugntgrss7d_`p'>6) if drugntgrss7d_`p'!=.
				la var harddrugsdailyuser_`p' "Indicator for take hard drugs daily"
				
			gen druguser_`p'=0 if  (grassever_`p'!=. | harddrugsever_`p'!=.)
			replace druguser_`p'=1 if (grassever_`p'==1 | harddrugsever_`p'==1)
				la var druguser_`p' "Indicator for usually smokes grass or takes hard drugs"
		
		// SUBSTANCE ABUSE
		
			egen subabuse_`p' = rowtotal(drinkboozeever_`p' grassever_`p' harddrugsever_`p'),m
				la var subabuse_`p' "Index of Substance Abuse (0-3)"
		
		// DRUGS DEALING
	 
			gen drugssellever_`p' = (drugsellself_`p'==1 | drugsell4w_`p'==1 | drugsell2w_`p'==1)
			replace drugssellever_`p'=. if drugsellself_`p'==. & drugsell4w_`p'==. & drugsell2w_`p'==.
				la var drugssellever_`p' "Indicator for usually Sells drugs"
	  
		}

		// AVERAGE 7D and LAST 7D
				
			egen druggrassavg7d_e = rowmean (druggrass7d_e druggrassprev7d_e) if p1_e5m ==1 | p1_e7m ==1 | p1_e12m ==1 | p1_e13m ==1 | p2_e2wks ==1 | p2_e2w2w==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
				la var druggrassavg7d_e "Drugs: Grass Time 7d Avg"
		
		 	egen drinkboozeavg7d_e = rowmean (drinkbooze7d_e drinkboozeprev7d_e) if p1_e5m ==1 | p1_e7m ==1 | p1_e12m ==1 | p1_e13m ==1 | p2_e2wks ==1 | p2_e2w2w==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
				la var drinkboozeavg7d_e "Drugs: Alcohol Time 7d Avg"
			
			egen drugntgrssavg7d_e = rowmean (drugntgrss7d_e drugntgrssprev7d_e) if p1_e5m ==1 | p1_e7m ==1 | p1_e12m ==1 | p1_e13m ==1 | p2_e2wks ==1 | p2_e2w2w==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
				la var drugntgrssavg7d_e "Drugs: Drugs not Grass Time 7d Avg"
 
	// ADDICTION 
	
	foreach x in b e {
		gen drinkboozeaddict_`x' = (drinkboozedailyuser_`x' == 1 & drinkboozeevday_`x' == 1) if (!missing(drinkboozedailyuser_`x')&!missing(drinkboozeevday_`x'))
			replace drinkboozeaddict_`x' = 0 if drinkboozeaddict_`x'==. & drinkboozeever_`x' ==0
			la var drinkboozeaddict_`x' "Addicted to alcohol"
			
		gen druggrassaddict_`x' = (grassdailyuser_`x' == 1 & druggrassevday_`x' == 1) if (!missing(grassdailyuser_`x')&!missing(druggrassevday_`x'))
			replace druggrassaddict_`x' = 0 if druggrassaddict_`x'==. & grassever_`x' ==0
			la var druggrassaddict_`x' "Addicted to grass"
			
		gen drugntgrssaddict_`x' = (harddrugsdailyuser_`x' == 1 & drugntgrssevday_`x' == 1) if (!missing(harddrugsdailyuser_`x')&!missing(drugntgrssevday_`x'))
			replace drugntgrssaddict_`x' = 0 if drugntgrssaddict_`x'==. & harddrugsever_`x' ==0
			la var drugntgrssaddict_`x' "Addicted to hard drugs"
	}

** RISK PREFERENCES **	
  
 	// RISK MONEY GAMES 
	 
		* 2 Different versions: version 1 for p1_e5m p3_b p1_b p2_b p1_e12m p1_e13m and version 2 for p1_e7m p2_e2w2w
			* Baseline
			sum g10c_b g10d_b g10e_b g10f_b if p3==1
			sum g10c_b g10d_b g10e_b g10f_b if surveyed_p1_r1_b==1
			sum g10c_b g10d_b g10e_b g10f_b if surveyed_p2_r1_b==1
			
			* Endline
			sum g10c_e g10d_e g10e_e g10f_e if p1_e5m==1
			sum g10c_e g10d_e g10e_e g10f_e if p1_e12m==1
			sum g10c_e g10d_e g10e_e g10f_e if p1_e13m==1
			sum g10c_e g10d_e g10e_e g10f_e if p3_e2w==1
			sum g10c_e g10d_e g10e_e g10f_e if p3_e5w==1
			sum g10cv2_e g10dv2_e g10ev2_e g10fv2_e if p1_e7m==1
			sum g10cv2_e g10dv2_e g10ev2_e g10fv2_e if p2_e2w2w==1
  
		* Rename the first version v1 (This should be in the individual dofiles)
			ren g10c_b g10cv1_b
			ren g10d_b g10dv1_b
			ren g10e_b g10ev1_b
			ren g10f_b g10fv1_b
			
			ren g10c_e g10cv1_e
			ren g10d_e g10dv1_e
			ren g10e_e g10ev1_e 
			ren g10f_e g10fv1_e
			
		* Generate a combined version 
			gen g10c_b = g10cv1_b
			gen g10d_b = g10dv1_b
			gen g10e_b = g10ev1_b
			gen g10f_b = g10fv1_b
			
			gen g10c_e = g10cv1_e if p1_e5m==1 | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
			replace g10c_e = g10cv2_e if p1_e7m==1 | p2_e2w2w ==1
			gen g10d_e = g10dv1_e if p1_e5m==1 | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1| p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
			replace g10d_e = g10dv2_e if p1_e7m==1 | p2_e2w2w ==1
			gen g10e_e = g10ev1_e if p1_e5m==1 | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1| p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
			replace g10e_e = g10ev2_e if p1_e7m==1 | p2_e2w2w ==1
			gen g10f_e = g10fv1_e if p1_e5m==1 | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1| p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
			replace g10f_e = g10fv2_e if p1_e7m==1 | p2_e2w2w ==1

		* Generate indices
			foreach p in b e {
				gen risk_game_real_`p' = 1 if g10c_`p'==2 & g10e_`p' ==2 
				replace risk_game_real_`p' = 2 if g10c_`p'==2 & g10e_`p' ==1
				replace risk_game_real_`p' = 3 if g10c_`p'==1 & g10d_`p' ==2
				replace risk_game_real_`p' = 4 if g10c_`p'==1 & g10d_`p' ==1
					la var risk_game_real_`p' "Risk total index ADD RISK AVERSE (Real money game) (1-4)"
				
				gen risk_game_resc_`p' = risk_game_real_`p' - 1
					la var risk_game_resc_`p' "Risk total index ADD RISK AVERSE (0-3)"
			 
				gen lossaversion_game_real_`p' = (g10f_`p'==1) if g10f_`p'!=.
					la var lossaversion_game_real_`p' "Loss Aversion"
					
				gen riskaversion_game_real_`p' = risk_game_real_`p' + lossaversion_game_real_`p'
					la var riskaversion_game_real_`p' "Risk Aversion Index"
			/* Generate rescaled components */
				foreach x in g10c  g10d  g10e {
					qui gen `x'_resc_`p' = 2 - `x'_`p'
						la var `x'_resc_`p' "`x' rescaled, 1: more risk averse"
				}
			}
 
	// Risk declared ADD RISK AVERSE (July 2014)
	
			* Was 200=1; 75=2 (higher=less risky); we change 75=0 (higher=more risky)
				foreach var in risk_decl_keepjob200vs75_b risk_decl_keepjob250vs50_b   {
					gen `var'_resc= `var' 
					replace `var'_resc=0 if `var'_resc==2
						la var `var'_resc "Rescaled: `var' higher=more risky"
				}	
				
				foreach var in risk_decl_keepjob200vs75_e risk_decl_keepjob250vs50_e  {
					gen `var'_resc= `var'
					replace `var'_resc=0 if `var'_resc==2
						la var `var'_resc "Rescaled: `var' higher=more risky"
				}	
				
					rename risk_decl_keepjob200vs75_b_resc risk_decl_keepjob200vs75_resc_b
					rename risk_decl_keepjob200vs75_e_resc risk_decl_keepjob200vs75_resc_e
					rename risk_decl_keepjob250vs50_b_resc risk_decl_keepjob250vs50_resc_b
					rename risk_decl_keepjob250vs50_e_resc risk_decl_keepjob250vs50_resc_e
	
					label define keepjobs 1 "200 USD" 0 "75 USD" 
					label values risk_decl_keepjob200vs75_resc_b risk_decl_keepjob200vs75_resc_e risk_decl_keepjob250vs50_resc_b risk_decl_keepjob250vs50_resc_e keepjobs 

			* Rescale risk_decl_plentyprofit* so that higher=more risky
				foreach var in risk_decl_plentyprofit_b risk_decl_plentyprofit_e {
					gen `var'_resc= `var' 
					replace `var'_resc=0 if `var'_resc==2
						la var `var'_resc "Rescaled: `var' higher=more risky"
				}
					
				rename risk_decl_plentyprofit_b_resc risk_decl_plentyprofit_resc_b 
				rename risk_decl_plentyprofit_e_resc risk_decl_plentyprofit_resc_e
				
				label define plentyprofits 1 "plenty profit" 0 "Low profit"
				label values risk_decl_plentyprofit_resc_b risk_decl_plentyprofit_resc_e plentyprofits
				

			* Rescale risk_decl_gamble* so that higher=more risky
				foreach var in risk_decl_gamble_b risk_decl_gamble_e {
					gen `var'_resc= `var' 
					recode `var'_resc (4=0) (3=1) (2=2) (1=3)
						la var `var'_resc "Rescaled: `var' higher=more risky"
				}
				
				rename risk_decl_gamble_b_resc risk_decl_gamble_resc_b 
				rename risk_decl_gamble_e_resc risk_decl_gamble_resc_e
	
				label define games 0 "no" 1 "one one time" 2 "sometimes" 3 "everytime" 
				label values risk_decl_gamble_resc_b risk_decl_gamble_resc_e games

					
	*Create one KeepJob variable* 

		generate risk_decl_keepjob_b=1 if risk_decl_keepjob200vs75_resc_b==0 & risk_decl_keepjob250vs50_resc_b==0
		replace risk_decl_keepjob_b=2 if (risk_decl_keepjob200vs75_resc_b==0 & risk_decl_keepjob250vs50_resc_b==1) | (risk_decl_keepjob200vs75_resc_b==1 & risk_decl_keepjob250vs50_resc_b==0) 
		replace risk_decl_keepjob_b=3 if risk_decl_keepjob200vs75_resc_b==1 & risk_decl_keepjob250vs50_resc_b==1

		generate risk_decl_keepjob_e=1 if risk_decl_keepjob200vs75_resc_e==0 & risk_decl_keepjob250vs50_resc_e==0
		replace risk_decl_keepjob_e=2 if (risk_decl_keepjob200vs75_resc_e==0 & risk_decl_keepjob250vs50_resc_e==1) | (risk_decl_keepjob200vs75_resc_e==1 & risk_decl_keepjob250vs50_resc_e==0) 
		replace risk_decl_keepjob_e=3 if risk_decl_keepjob200vs75_resc_e==1 & risk_decl_keepjob250vs50_resc_e==1

		label var risk_decl_keepjob_b "Keep Job (RiskTime: tr21,22)"
		label var risk_decl_keepjob_e "Keep Job (RiskTime: tr21, 20)"


** TIME PREFERENCES **	
 		
	ren g9e_b g9ev1_b
	ren g9f_b g9fv1_b
	ren g9g_b g9gv1_b
	ren g9h_b g9hv1_b
	ren g9i_b g9iv1_b
	ren g9j_b g9jv1_b
	
	ren g9e_e g9ev1_e
	ren g9f_e g9fv1_e
	ren g9g_e g9gv1_e
	ren g9h_e g9hv1_e
	ren g9i_e g9iv1_e
	ren g9j_e g9jv1_e
	
	gen g9e_b = g9ev1_b if p1==1 | p2 ==1 | p3 ==1 
	gen g9f_b = g9fv1_b if p1==1 | p2 ==1 | p3 ==1 
	gen g9g_b = g9gv1_b if p1==1 | p2 ==1 | p3 ==1
	gen g9h_b = g9hv1_b if p1==1 | p2 ==1 | p3 ==1
	gen g9i_b = g9iv1_b if p1==1 | p2 ==1 | p3 ==1
	gen g9j_b = g9jv1_b if p1==1 | p2 ==1 | p3 ==1
	
	gen g9e_e = g9ev1_e if p1_e3wks==1 | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
	replace g9e_e = g9ev2_e if p1_e5m ==1 | p2_e2wks ==1
	replace g9e_e = g9ev3_e if p1_e7m ==1 | p2_e2w2w ==1
	
	gen g9f_e = g9fv1_e if p1_e3wks==1 | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
	replace g9f_e = g9fv2_e if p1_e5m ==1 | p2_e2wks ==1
	replace g9f_e = g9fv3_e if p1_e7m ==1 | p2_e2w2w ==1
	
	gen g9g_e = g9gv1_e if p1_e3wks==1 | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
	replace g9g_e = g9gv2_e if p1_e5m ==1 | p2_e2wks ==1
	replace g9g_e = g9gv3_e if p1_e7m ==1 | p2_e2w2w ==1
	
	gen g9h_e = g9hv1_e if p1_e3wks==1 | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
	replace g9h_e = g9hv2_e if p1_e5m ==1 | p2_e2wks ==1
	replace g9h_e = g9hv3_e if p1_e7m ==1 | p2_e2w2w ==1
	
	gen g9i_e = g9iv1_e if p1_e3wks==1 | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
	replace g9i_e = g9iv2_e if p1_e5m ==1 | p2_e2wks ==1
	replace g9i_e = g9iv3_e if p1_e7m ==1 | p2_e2w2w ==1
	
	gen g9j_e = g9jv1_e if p1_e3wks==1 | p1_e12m ==1 | p1_e13m ==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m==1 | p2_e13m==1 | p3_e12m==1 | p3_e13m==1
	replace g9j_e = g9jv2_e if p1_e5m ==1 | p2_e2wks ==1
	replace g9j_e = g9jv3_e if p1_e7m ==1 | p2_e2w2w ==1
 
	foreach p in b e {	
			
		// Patience and time inconsistency - Real money game trade-offs, in IBMs 

			* Variables for p1_e3wks and p2_e2wks
				sum g9e_`p' g9g_`p' g9h_`p' g9f_`p' g9i_`p' g9j_`p'
			
			* Sub Index : Patience Score
				
				gen patient0_real_`p'=.
				gen patient1_real_`p'=. 

				* Now versus two weeks 
					replace patient0_real_`p'=0 if g9e_`p'==1 & g9g_`p'==1
					replace patient0_real_`p'=1 if g9e_`p'==1 & g9g_`p'==2 
					replace patient0_real_`p'=2 if g9e_`p'==2 & g9h_`p'==1 
					replace patient0_real_`p'=3 if g9e_`p'==2 & g9h_`p'==2 
						la var patient0_real_`p' "Patience Score Now (Real money game) (0-3)"

				* Two weeks versus four weeks 
					replace patient1_real_`p'=0 if g9f_`p'==1 & g9i_`p'==1 
					replace patient1_real_`p'=1 if g9f_`p'==1 & g9i_`p'==2 
					replace patient1_real_`p'=2 if g9f_`p'==2 & g9j_`p'==1 
					replace patient1_real_`p'=3 if g9f_`p'==2 & g9j_`p'==2 
						la var patient1_real_`p' "Patience Score 2 weeks (Real money game) (0-3)"
	
			* Index 	
				
				gen patient_game_real_`p' = patient0_real_`p' + patient1_real_`p'
					la var patient_game_real_`p' "Patience total index (IBM) (0-6)"
					
				gen inconsistent_game_real_`p' = patient1_real_`p' - patient0_real_`p'
					la var inconsistent_game_real_`p' "Time inconsistency index (IBM) (-3 to 3) higher==lack of impulse control"
					
				gen inconsistent_game_resc_`p' = inconsistent_game_real_`p' + 3
					la var inconsistent_game_resc_`p' "Time inconsistency index (IBM) (0 to 6)"
					
				gen inconsistent_game_real_dum_`p' = (inconsistent_game_real_`p'>0) if inconsistent_game_real_`p'!=.
					la var inconsistent_game_real_dum_`p' "Time inconsistency indicator (IBM) 1 if lack of impulse control"

				bysort phase round: summ patient0_real_`p' patient1_real_`p' patient_game_real_`p' inconsistent_game_real_`p' inconsistent_game_real_dum_`p'

		}
	
	
		foreach p in b e {	
		
	// Patience and time inconsistency - Declared/Hypothetical money game trade-offs, in survey
	
		* Variables for p1_e5m and p1_e3wks
			summ time_hyp_mnygm1_`p' time_hyp_mnygm2_`p' time_hyp_mnygm3_`p' time_hyp_mnygm4_`p' time_hyp_mnygm5_`p' time_hyp_mnygm6_`p'
			destring time_hyp_mnygm1_`p' time_hyp_mnygm3_`p' time_hyp_mnygm4_`p' time_hyp_mnygm5_`p', force replace		
			* Sub Index : Patience Score
				
				gen patient0_decl_`p'=.
				gen patient1_decl_`p'=. 

				* Now versus two weeks 
					replace patient0_decl_`p'=0 if time_hyp_mnygm1_`p'==1 & time_hyp_mnygm3_`p'==1
					replace patient0_decl_`p'=1 if time_hyp_mnygm1_`p'==1 & time_hyp_mnygm3_`p'==2
					replace patient0_decl_`p'=2 if time_hyp_mnygm1_`p'==2 & time_hyp_mnygm4_`p'==1
					replace patient0_decl_`p'=3 if time_hyp_mnygm1_`p'==2 & time_hyp_mnygm4_`p'==2
						la var patient0_decl_`p' "Patience score now (Declared money game) (0-3)"
				
				* Two weeks versus four weeks 
					replace patient1_decl_`p'=0 if time_hyp_mnygm2_`p'==1 & time_hyp_mnygm5_`p'==1
					replace patient1_decl_`p'=1 if time_hyp_mnygm2_`p'==1 & time_hyp_mnygm5_`p'==2
					replace patient1_decl_`p'=2 if time_hyp_mnygm2_`p'==2 & time_hyp_mnygm6_`p'==1
					replace patient1_decl_`p'=3 if time_hyp_mnygm2_`p'==2 & time_hyp_mnygm6_`p'==2
						la var patient1_decl_`p' "Patience score 2wks (Declared money game) (0-3)"
					
			* Index 		
				
				gen patient_game_decl_`p' = patient0_decl_`p' + patient1_decl_`p'
					la var patient_game_decl_`p' "Patience total index (Declared money game) (0 6)"
					qui sum patient_game_decl_`p' 
					qui gen patient_game_declstd_`p' = (patient_game_decl_`p'-r(mean))/r(sd)
					
				gen inconsistent_game_decl_`p' = patient1_decl_`p' - patient0_decl_`p'
					la var inconsistent_game_decl_`p' "Time inconsistency index (Declared money game) (-3 to 3)"
					qui sum inconsistent_game_decl_`p' 
					qui gen inconsistent_game_declstd_`p' = (inconsistent_game_decl_`p'-r(mean))/r(sd)
					
				gen inconsistent_game_decl_dum_`p' = (inconsistent_game_decl_`p'>0 & inconsistent_game_decl_`p'!=.) if inconsistent_game_decl_`p'!=.
					la var inconsistent_game_decl_dum_`p' "Time inconsistency indicator (Declared money game)"
				
				
				bysort phase round: summ patient0_decl_`p' patient1_decl_`p' patient_game_decl_`p' inconsistent_game_decl_`p' inconsistent_game_decl_dum_`p'
		 
		}
		
	
	// Declared patience measures
		
		foreach p in b e {	
		
		* Variables
			sum time_decl_waitexam2dys_`p' time_decl_waitexam1dys_`p' time_decl_waitexam3dys_`p' time_decl_waitexam1w_`p' time_decl_patient_`p' time_decl_saveproblems_`p' time_decl_hidemoney_`p' time_decl_umbrellas_`p' time_decl_medicine_`p' time_decl_celebrate_`p' time_decl_regretspend_`p'
			codebook time_decl_waitexam2dys_`p' time_decl_waitexam1dys_`p' time_decl_waitexam3dys_`p' time_decl_waitexam1w_`p' time_decl_patient_`p' time_decl_saveproblems_`p' time_decl_hidemoney_`p' time_decl_umbrellas_`p' time_decl_medicine_`p' time_decl_celebrate_`p' time_decl_regretspend_`p'
			 
		* Wiating for a medical exam
			gen time_decl_waitexam_`p'=0
			replace time_decl_waitexam_`p'=1 if time_decl_waitexam1dys_`p'==1
			replace time_decl_waitexam_`p'=2 if time_decl_waitexam2dys_`p'==1
			replace time_decl_waitexam_`p'=3 if time_decl_waitexam3dys_`p'==1
			replace time_decl_waitexam_`p'=7 if time_decl_waitexam1w_`p'==1
			replace time_decl_waitexam_`p'=. if time_decl_waitexam1dys_`p'==. & time_decl_waitexam2dys_`p'==.
				la var time_decl_waitexam_`p' "How many days would you wait for a free medical exam?"

		* Positive questions: Change to 0-No 1-One one time 2-Sometimes 3-Everytime
			foreach var in patient saveproblems hidemoney  {
				gen time_decl_`var'_resc_`p' = time_decl_`var'_`p'*-1+4
				la var time_decl_`var'_resc_`p' "Rescaled: `var'"
			}
		* Positive questions: Change to 0-No 1-One one time 2-Sometimes 3-Everytime
			foreach var in avdmnywstingfrnds avdthvngfrnds  {
				gen th_`var'_resc_`p' = time_hyp_`var'_`p'*-1+4
				la var th_`var'_resc_`p' "Rescaled: `var'"
			}	
			
		* Change to 0-not patient 1-patient instead of 1 and 2
			foreach var in time_decl_umbrellas time_decl_medicine {
				gen `var'_resc_`p' = `var'_`p'-1
				la var `var'_resc_`p' "Rescaled: `var'"
			}
							
		* Negative question : Change to 0-Everytime 1-Sometimes 2-One one time 3-No
			foreach var in time_decl_celebrate time_decl_regretspend {
				gen `var'_resc_`p' = `var'_`p'-1
				la var `var'_resc_`p' "Rescaled: `var'"
			}
									
		* No change
			* time_decl_patiencelad

		* Analyze responses
			gl time "time_decl_waitexam_`p' time_decl_patient_resc_`p' time_decl_saveproblems_resc_`p' time_decl_umbrellas_resc_`p' time_decl_medicine_resc_`p' time_decl_celebrate_resc_`p' time_decl_patienceladder_`p' time_decl_hidemoney_resc_`p' time_decl_regretspend_resc_`p'"
			summ $time, d
			pwcorr $time, star (.05)
			factor $time
				rotate
			
		
	 }
	 
	// Impulsiveness	
		* Endline p1_e5m p1_e12m p2_e2wks p3_e2w
		* Baseline p3_b p2_b

		foreach p in b e {	
	
		* Variables
			summ bimpls_*_`p' time_decl_hidemoney_`p' time_decl_regretspend_`p'
			
		* Positive questions: Change to 0-Never 1-One one time 2-Sometimes 3-Everytime
			foreach var in bimpls_present bimpls_buy bimpls_act bimpls_talk bimpls_squirm bimpls_concentrate  {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'*-1+4
				la var `var'_resc_`p' "`lab' (Rescaled)"
			}
	
		* Negative question : Change to 0-Everytime 1-Sometimes 2-One one time 3-Never
			foreach var in bimpls_control {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'-1
				la var `var'_resc_`p' "`lab'"
			}		

		* Analyze responses
			summ bimpls_buy_resc_`p' bimpls_act_resc_`p' bimpls_talk_resc_`p' bimpls_squirm_resc_`p' bimpls_concentrate_resc_`p' bimpls_present_resc_`p' bimpls_control_resc_`p' time_decl_hidemoney_resc_`p' time_decl_regretspend_resc_`p'
			pwcorr bimpls_buy_resc_`p' bimpls_act_resc_`p' bimpls_talk_resc_`p' bimpls_squirm_resc_`p' bimpls_concentrate_resc_`p' bimpls_present_resc_`p' bimpls_control_resc_`p' time_decl_hidemoney_resc_`p' time_decl_regretspend_resc_`p'
			factor bimpls_buy_resc_`p' bimpls_act_resc_`p' bimpls_talk_resc_`p' bimpls_squirm_resc_`p' bimpls_concentrate_resc_`p' bimpls_present_resc_`p' bimpls_control_resc_`p' time_decl_hidemoney_resc_`p' time_decl_regretspend_resc_`p'
				rotate
				summ bimpls_buy_resc_`p' bimpls_act_resc_`p' bimpls_talk_resc_`p' bimpls_squirm_resc_`p' bimpls_concentrate_resc_`p' bimpls_present_resc_`p' bimpls_control_resc_`p' time_decl_hidemoney_resc_`p' time_decl_regretspend_resc_`p'
			
		* Generate declared impulsiveness index
			gen impulsive_`p' = bimpls_buy_resc_`p' + bimpls_act_resc_`p' + bimpls_talk_resc_`p' + bimpls_squirm_resc_`p' + bimpls_concentrate_resc_`p' + bimpls_present_resc_`p' + bimpls_control_resc_`p' + time_decl_regretspend_resc_`p'
				la var impulsive_`p' "Impulviveness Index (0-20) Add index of 8 survey questions"
				
			bysort phase round: summ impulsive_`p'

		* Make separate version with low and high emphasis components
			gen impulsive_g1_`p' = bimpls_buy_resc_`p' + bimpls_act_resc_`p' + bimpls_talk_resc_`p' + bimpls_present_resc_`p' + bimpls_control_resc_`p'
				la var impulsive_g1_`p' "Impulsiveness indicator, emphasis greater than 1" /// See "variable construction/CBT Training Emphasis.xlsx"
				
			gen impulsive_le1_`p' = bimpls_squirm_resc_`p' + bimpls_concentrate_resc_`p' + time_decl_regretspend_resc_`p'
				la var impulsive_le1_`p' "Impulsiveness indicator, emphasis less than or equal to 1" /// See "variable construction/CBT Training Emphasis.xlsx"
				
			gen impulsive_g15_`p' = bimpls_buy_resc_`p' + bimpls_act_resc_`p' + bimpls_present_resc_`p' + bimpls_control_resc_`p'
				la var impulsive_g15_`p' "Impulsiveness indicator, emphasis greater than 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"
				
			gen impulsive_le15_`p' = bimpls_squirm_resc_`p' + bimpls_concentrate_resc_`p' + time_decl_regretspend_resc_`p' + bimpls_talk_resc_`p'
				la var impulsive_le15_`p' "Impulsiveness indicator, emphasis less than or equal to 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"

			gen impulsive_g2_`p' = bimpls_buy_resc_`p' + bimpls_act_resc_`p' + bimpls_present_resc_`p' + bimpls_control_resc_`p'
				la var impulsive_g2_`p' "Impulsiveness indicator, emphasis greater than 2" /// See "variable construction/CBT Training Emphasis.xlsx"
				
			gen impulsive_le2_`p' = bimpls_squirm_resc_`p' + bimpls_concentrate_resc_`p' + time_decl_regretspend_resc_`p' + bimpls_talk_resc_`p'
				la var impulsive_le2_`p' "Impulsiveness indicator, emphasis less than or equal to 2" /// See "variable construction/CBT Training Emphasis.xlsx"
				
		}

 	// DELAY OF GRATIFICATION 
	
		* Water Games (p1_b only)
			 
			* Time takes Water  (minutes after 00:00)
				gen watertakemin_b =  wg_g1hh_b*60 +  wg_g1hm_b if wg_g1hapm_b == "AM" | (wg_g1hapm_b == "PM" & wg_g1hh_b == 12)
				replace watertakemin_b = (wg_g1hh_b+12)*60 +  wg_g1hm_b if wg_g1hapm_b == "PM"  & wg_g1hh_b != 12
					la var watertakemin_b "Water: Time takes Water  (minutes after 00:00)"
			
			* Times to take Water 
				gen timestotakewater_b = watertakemin_b - gamestart_b if p1==1
				replace timestotakewater_b = 0 if watertakemin_b ==. & p1==1
					la var timestotakewater_b "Water: Time to take water"

			* 1 if took the water
				gen timestotakewaterdum_b = (timestotakewater_b!=0 & timestotakewater_b!=.) if p1==1
					la var timestotakewaterdum_b "Water: 1 if took the water"
				
				egen timestotakewaterstd_b =std(timestotakewater_b) if p1==1
		

		* Soft drink
			 
			* Interview start (minutes after 00:00)
				gen datestartmin_b= datestarth_b*60 + datestartm_b
					la var datestartmin_b "Interviw start (minutes after 00:00)"
				
			* Time to take Soft Drink (minutes after 00:00)
				gen sdtakemin_b =  sdchoosechecktimeh_b*60 +  sdchoosechecktimem_b 
					la var sdtakemin_b "Soft Drink: Time takes Water  (minutes after 00:00)"
			
			* Time to take the soft drink 
				gen timestotakesd_b =  sdtakemin_b - datestartmin_b if p2==1  & sdtakemin_b!=.
				replace timestotakesd_b = . if timestotakesd_b <0
				replace timestotakesd_b = 0 if sdchoosecheck_b==1
				la var timestotakesd_b "Soft Drink: Time to take soft drink"
 
			* Took Soft drink
				foreach p in b e {	
		 
					* Variables 	
					cap summ drinktoday_`p' drinktodaytime_`p' eattoday_`p' eattodaytime_`p' sdflavor_`p' sdthirsty_`p' sdbottle_`p' sdtaste_`p' sdchoose_`p' sdchoosecheck_`p' sdchoosechecktime_`p' 
									
					gen take_drink_`p' = (sdchoosecheck_`p'*-1)+3
						la var take_drink_`p' "Took soft drink (0=end, 1=middle, 2=beginning)"
			
					bysort phase round: summ take_drink_`p'
					
				} 
			 
** PERSONALITY MEASURES **	
 
	// Conscientiousness
	
		foreach p in b e {	
	
		* Variables 
			summ cnsc_prepare_`p' cnsc_details_`p' cnsc_doitright_`p' cnsc_plans_`p' cnsc_getby_`p' cnsc_work_`p' cnsc_shirk_`p' cnsc_complete_`p'

		* Positive questions: Change to 0-Really Disagree 1-Disagree 2-Agree 3-Really Agree
			foreach var in cnsc_prepare cnsc_details cnsc_doitright cnsc_plans cnsc_getby {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'*-1+4
				la var `var'_resc_`p' "`lab' (Rescaled)"
			}
	
		* Negative question : Change to 0-Really Agree 1-Agree 2-Disagree 3-Really Disagree
			foreach var in cnsc_work cnsc_shirk cnsc_complete {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'-1
				la var `var'_resc_`p' "`lab'"
			}		

		* Analyze responses
			summ cnsc_prepare_resc_`p' cnsc_details_resc_`p' cnsc_doitright_resc_`p' cnsc_plans_resc_`p' cnsc_getby_resc_`p' cnsc_work_resc_`p' cnsc_shirk_resc_`p' cnsc_complete_resc_`p' 
			pwcorr cnsc_prepare_resc_`p' cnsc_details_resc_`p' cnsc_doitright_resc_`p' cnsc_plans_resc_`p' cnsc_getby_resc_`p' cnsc_work_resc_`p' cnsc_shirk_resc_`p' cnsc_complete_resc_`p'
			factor cnsc_prepare_resc_`p' cnsc_details_resc_`p' cnsc_doitright_resc_`p' cnsc_plans_resc_`p' cnsc_getby_resc_`p' cnsc_work_resc_`p' cnsc_shirk_resc_`p' cnsc_complete_resc_`p'

		* Generate declared Conscientiousness index
			egen conscientious_`p' = rowtotal(cnsc_prepare_resc_`p' cnsc_details_resc_`p' cnsc_doitright_resc_`p' cnsc_plans_resc_`p' cnsc_getby_resc_`p' cnsc_work_resc_`p' cnsc_shirk_resc_`p' cnsc_complete_resc_`p'), m
				la var conscientious_`p' "Conscientiousness Index (0-23) Add index of 8 survey questions"
				
		* Generate versions of the index that separate high and low empahsis questions
		
			egen conscientious_g1_`p' = rowtotal(cnsc_details_resc_`p' cnsc_plans_resc_`p' cnsc_shirk_resc_`p' cnsc_complete_resc_`p'), m
				la var conscientious_g1_`p' "Conscientiousness indicator, emphasis greater than 1" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen conscientious_le1_`p' = rowtotal(cnsc_prepare_resc_`p' cnsc_doitright_resc_`p' cnsc_work_resc_`p' cnsc_getby_resc_`p'), m
				la var conscientious_le1_`p' "Conscientiousness indicator, emphasis greater than 1" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen conscientious_g15_`p' = rowtotal(cnsc_plans_resc_`p' cnsc_shirk_resc_`p' cnsc_complete_resc_`p'), m
				la var conscientious_g15_`p' "Conscientiousness indicator, emphasis greater than 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen conscientious_le15_`p' = rowtotal(cnsc_details_resc_`p' cnsc_prepare_resc_`p' cnsc_doitright_resc_`p' cnsc_work_resc_`p' cnsc_getby_resc_`p'), m
				la var conscientious_le15_`p' "Conscientiousness indicator, emphasis greater than 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen conscientious_g2_`p' = rowtotal(cnsc_plans_resc_`p'), m
				la var conscientious_g2_`p' "Conscientiousness indicator, emphasis greater than 2" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen conscientious_le2_`p' = rowtotal(cnsc_details_resc_`p' cnsc_prepare_resc_`p' cnsc_doitright_resc_`p' cnsc_work_resc_`p' cnsc_getby_resc_`p'  cnsc_shirk_resc_`p' cnsc_complete_resc_`p'), m
				la var conscientious_le2_`p' "Conscientiousness indicator, emphasis greater than 2" /// See "variable construction/CBT Training Emphasis.xlsx"
		
		}
		
	// Neuroticism
	
		foreach p in b e {	
	
		* Variables 
			summ nrtc_sad_`p' nrtc_worry_`p' nrtc_threaten_`p' nrtc_offend_`p' nrtc_stress_`p' nrtc_disturb_`p' nrtc_relax_`p' nrtc_bother_`p'
 
		* Positive questions: Change to 0-Really Disagree 1-Disagree 2-Agree 3-Really Agree
			foreach var in nrtc_sad nrtc_worry nrtc_threaten nrtc_offend nrtc_stress nrtc_disturb {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'*-1+4
				la var `var'_resc_`p' "`lab' (Rescaled)"
			}
	
		* Negative question : Change to 0-Really Agree 1-Agree 2-Disagree 3-Really Disagree
			foreach var in nrtc_relax nrtc_bother {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'-1
				la var `var'_resc_`p' "`lab'"
			}		

		* Analyze responses
			summ nrtc_sad_resc_`p' nrtc_worry_resc_`p' nrtc_threaten_resc_`p' nrtc_offend_resc_`p' nrtc_stress_resc_`p' nrtc_disturb_resc_`p' nrtc_relax_resc_`p' nrtc_bother_resc_`p' 
			pwcorr nrtc_sad_resc_`p' nrtc_worry_resc_`p' nrtc_threaten_resc_`p' nrtc_offend_resc_`p' nrtc_stress_resc_`p' nrtc_disturb_resc_`p' nrtc_relax_resc_`p' nrtc_bother_resc_`p'
			factor nrtc_sad_resc_`p' nrtc_worry_resc_`p' nrtc_threaten_resc_`p' nrtc_offend_resc_`p' nrtc_stress_resc_`p' nrtc_disturb_resc_`p' nrtc_relax_resc_`p' nrtc_bother_resc_`p'

		* Generate declared neurotism index
			egen neurotic_`p' = rowtotal(nrtc_sad_resc_`p' nrtc_worry_resc_`p' nrtc_threaten_resc_`p' nrtc_offend_resc_`p' nrtc_stress_resc_`p' nrtc_disturb_resc_`p' nrtc_relax_resc_`p' nrtc_bother_resc_`p'), m
				la var neurotic_`p' "Neurotism Index (0-22) Additive index of 8 questions"
				
		* Create second version with low and high emphasis components
			egen neurotic_g1_`p' = rowtotal(nrtc_sad_resc_`p' nrtc_worry_resc_`p' nrtc_threaten_resc_`p' nrtc_offend_resc_`p' nrtc_stress_resc_`p' nrtc_disturb_resc_`p' nrtc_bother_resc_`p'), m
				la var neurotic_g1_`p' "Neuroticism index, emphasis greater than 1" /// See "variable construction/CBT Training Emphasis.xlsx"
			
			egen neurotic_le1_`p' = rowtotal(nrtc_relax_resc_`p'), m
				la var neurotic_le1_`p' "Neuroticism index, emphasis greater than 1" /// See "variable construction/CBT Training Emphasis.xlsx"
				
			egen neurotic_g15_`p' = rowtotal(nrtc_worry_resc_`p' nrtc_threaten_resc_`p' nrtc_disturb_resc_`p' nrtc_bother_resc_`p'), m
				la var neurotic_g15_`p' "Neuroticism index, emphasis greater than 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"
			
			egen neurotic_le15_`p' = rowtotal(nrtc_sad_resc_`p' nrtc_relax_resc_`p' nrtc_offend_resc_`p' nrtc_stress_resc_`p'), m
				la var neurotic_le15_`p' "Neuroticism index, emphasis greater than 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen neurotic_g2_`p' = rowtotal(nrtc_bother_resc_`p'), m
				la var neurotic_g2_`p' "Neuroticism index, emphasis greater than 2" /// See "variable construction/CBT Training Emphasis.xlsx"
			
			egen neurotic_le2_`p' = rowtotal(nrtc_disturb_resc_`p' nrtc_threaten_resc_`p' nrtc_worry_resc_`p' nrtc_sad_resc_`p' nrtc_relax_resc_`p' nrtc_offend_resc_`p' nrtc_stress_resc_`p'), m
				la var neurotic_le2_`p' "Neuroticism index, emphasis greater than 2" /// See "variable construction/CBT Training Emphasis.xlsx"

		}
	
			
	// Grit/Perserverence
	
		 foreach p in b e {	
	
		* Variables 
			summ prsv_overcome_`p' prsv_ambitious_`p' prsv_discourage_`p' prsv_achieveimp_`p' prsv_driven_`p' prsv_changeplan_`p' prsv_achievenoimp_`p'
			
		* Positive questions: Change to 0-Really Disagree 1-Disagree 2-Agree 3-Really Agree
			foreach var in prsv_overcome prsv_ambitious prsv_discourage prsv_achieveimp prsv_driven {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'*-1+4
				la var `var'_resc_`p' "`lab' (Rescaled)"
			}
	
		* Negative question : Change to 0-Really Agree 1-Agree 2-Disagree 3-Really Disagree
			foreach var in prsv_changeplan prsv_achievenoimp {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'-1
				la var `var'_resc_`p' "`lab'"
			}		

		* Analyze responses
			summ prsv_overcome_resc_`p' prsv_ambitious_resc_`p' prsv_discourage_resc_`p' prsv_achieveimp_resc_`p' prsv_driven_resc_`p' prsv_changeplan_resc_`p' prsv_achievenoimp_resc_`p'
			pwcorr prsv_overcome_resc_`p' prsv_ambitious_resc_`p' prsv_discourage_resc_`p' prsv_achieveimp_resc_`p' prsv_driven_resc_`p' prsv_changeplan_resc_`p' prsv_achievenoimp_resc_`p'
			factor prsv_overcome_resc_`p' prsv_ambitious_resc_`p' prsv_discourage_resc_`p' prsv_achieveimp_resc_`p' prsv_driven_resc_`p' prsv_changeplan_resc_`p' prsv_achievenoimp_resc_`p'

		* Generate declared perseverance index
			egen grit_`p' = rowtotal(prsv_overcome_resc_`p' prsv_ambitious_resc_`p' prsv_discourage_resc_`p' prsv_achieveimp_resc_`p' prsv_driven_resc_`p' prsv_changeplan_resc_`p' prsv_achievenoimp_resc_`p'), m
				la var grit_`p' "Perseverance Index (0-7) add index of 7 survey questions"
				
		* Create second version with low and high emphasis components
			egen grit_g1_`p' = rowtotal(prsv_overcome_resc_`p' prsv_ambitious_resc_`p' prsv_discourage_resc_`p' prsv_achieveimp_resc_`p' prsv_driven_resc_`p' prsv_changeplan_resc_`p' prsv_achievenoimp_resc_`p'), m
				la var grit_g1_`p' "Perseverence indicator, emphasis greater than 1" /// See "variable construction/CBT Training Emphasis.xlsx"
				
			gen grit_le1_`p' = .
				la var grit_le1_`p' "Perseverence indicator, emphasis less than or equal to 1" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen grit_g15_`p' = rowtotal(prsv_overcome_resc_`p' prsv_ambitious_resc_`p' prsv_discourage_resc_`p' prsv_achieveimp_resc_`p' prsv_changeplan_resc_`p'), m
				la var grit_g15_`p' "Perseverence indicator, emphasis greater than 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"
				
			egen grit_le15_`p' =  rowtotal(prsv_driven_resc_`p' prsv_achievenoimp_resc_`p'), m
				la var grit_le15_`p' "Perseverence indicator, emphasis less than or equal to 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"		
				
			egen grit_g2_`p' = rowtotal(prsv_overcome_resc_`p' prsv_ambitious_resc_`p' prsv_discourage_resc_`p' prsv_achieveimp_resc_`p' prsv_changeplan_resc_`p'), m
				la var grit_g2_`p' "Perseverence indicator, emphasis greater than 2" /// See "variable construction/CBT Training Emphasis.xlsx"
				
			egen grit_le2_`p' =  rowtotal(prsv_driven_resc_`p' prsv_achievenoimp_resc_`p'), m
				la var grit_le2_`p' "Perseverence indicator, emphasis less than or equal to 2" /// See "variable construction/CBT Training Emphasis.xlsx"	
	
		}
	
	// Reward responsiveness
	
		foreach p in b e {	
		
		* Variables 
			summ bas_goallout_`p' bas_noholds_`p' bas_doforfun_`p' bas_keepatit_`p' bas_feelexcite_`p' bas_seeopp_`p' bas_feelstrongly_`p' bas_wincontest_`p'
	
		* Positive questions: Change to 0-Really Disagree 1-Disagree 2-Agree 3-Really Agree
			foreach var in bas_goallout bas_noholds bas_doforfun bas_keepatit bas_feelexcite bas_seeopp bas_feelstrongly bas_wincontest {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'*-1+4
				la var `var'_resc_`p' "`lab' (Rescaled)"
			}
	
		* Analyze responses
			summ bas_goallout_resc_`p' bas_noholds_resc_`p' bas_doforfun_resc_`p' bas_keepatit_resc_`p' bas_feelexcite_resc_`p' bas_seeopp_resc_`p' bas_feelstrongly_resc_`p' bas_wincontest_resc_`p'
			pwcorr bas_goallout_resc_`p' bas_noholds_resc_`p' bas_doforfun_resc_`p' bas_keepatit_resc_`p' bas_feelexcite_resc_`p' bas_seeopp_resc_`p' bas_feelstrongly_resc_`p' bas_wincontest_resc_`p'
			factor bas_goallout_resc_`p' bas_noholds_resc_`p' bas_doforfun_resc_`p' bas_keepatit_resc_`p' bas_feelexcite_resc_`p' bas_seeopp_resc_`p' bas_feelstrongly_resc_`p' bas_wincontest_resc_`p'

		* Generate reward responsiveness index
			egen rewardresp_`p' = rowtotal(bas_goallout_resc_`p' bas_noholds_resc_`p' bas_doforfun_resc_`p' bas_keepatit_resc_`p' bas_feelexcite_resc_`p' bas_seeopp_resc_`p' bas_feelstrongly_resc_`p' bas_wincontest_resc_`p'), m
				la var rewardresp_`p' "Reward Responsiveness (0-23) add index of 8 survey questions"
				
		* Generage reward responsiveness using only low/high emphasis components
			gen rewardresp_g1_`p' = .
				la var rewardresp_g1_`p' "Reward Responsiveness, emphasis greater than 1"
			egen rewardresp_le1_`p' = rowtotal(bas_goallout_resc_`p' bas_noholds_resc_`p' bas_doforfun_resc_`p' bas_keepatit_resc_`p' bas_feelexcite_resc_`p' bas_seeopp_resc_`p' bas_feelstrongly_resc_`p' bas_wincontest_resc_`p'), m
				la var rewardresp_le1_`p' "Reward Responsiveness, emphasis less than or equal to 1"
				
			gen rewardresp_g15_`p' = .
				la var rewardresp_g15_`p' "Reward Responsiveness, emphasis greater than 1.5"
			egen rewardresp_le15_`p' = rowtotal(bas_goallout_resc_`p' bas_noholds_resc_`p' bas_doforfun_resc_`p' bas_keepatit_resc_`p' bas_feelexcite_resc_`p' bas_seeopp_resc_`p' bas_feelstrongly_resc_`p' bas_wincontest_resc_`p'), m
				la var rewardresp_le15_`p' "Reward Responsiveness, emphasis less than or equal to 1.5"
				
			gen rewardresp_g2_`p' = .
				la var rewardresp_g2_`p' "Reward Responsiveness, emphasis greater than 2"
			egen rewardresp_le2_`p' = rowtotal(bas_goallout_resc_`p' bas_noholds_resc_`p' bas_doforfun_resc_`p' bas_keepatit_resc_`p' bas_feelexcite_resc_`p' bas_seeopp_resc_`p' bas_feelstrongly_resc_`p' bas_wincontest_resc_`p'), m
				la var rewardresp_le2_`p' "Reward Responsiveness, emphasis less than or equal to 2"
		
		}
		
	// Locus of Control
	
		foreach p in b e {	
		
		* Variables 
			summ lc_choicesfuture_`p' lc_nocontrol_`p' lc_bizluck_`p' lc_tryhard_`p' lc_planswork_`p' lc_badluck_`p' lc_peoplestreets_`p' lc_success_`p'

		* Positive questions: Change to 0-Really Disagree 1-Disagree 2-Agree 3-Really Agree
			foreach var in lc_choicesfuture lc_tryhard lc_planswork lc_success {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'*-1+4
				la var `var'_resc_`p' "`lab' (Rescaled)"
			}
	
		* Negative question : Change to 0-Really Agree 1-Agree 2-Disagree 3-Really Disagree
			foreach var in  lc_nocontrol lc_bizluck lc_badluck lc_peoplestreets {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'-1
				la var `var'_resc_`p' "`lab'"
			}		
		
		
		* Analyze responses
			summ lc_choicesfuture_resc_`p' lc_nocontrol_resc_`p' lc_bizluck_resc_`p' lc_tryhard_resc_`p' lc_planswork_resc_`p' lc_badluck_resc_`p' lc_peoplestreets_resc_`p' lc_success_resc_`p'
			pwcorr lc_choicesfuture_resc_`p' lc_nocontrol_resc_`p' lc_bizluck_resc_`p' lc_tryhard_resc_`p' lc_planswork_resc_`p' lc_badluck_resc_`p' lc_peoplestreets_resc_`p' lc_success_resc_`p'
			factor lc_choicesfuture_resc_`p' lc_nocontrol_resc_`p' lc_bizluck_resc_`p' lc_tryhard_resc_`p' lc_planswork_resc_`p' lc_badluck_resc_`p' lc_peoplestreets_resc_`p' lc_success_resc_`p'
		
		* Generate locus of control index
			egen locuscontr_`p' = rowtotal(lc_choicesfuture_resc_`p' lc_nocontrol_resc_`p' lc_bizluck_resc_`p' lc_tryhard_resc_`p' lc_planswork_resc_`p' lc_badluck_resc_`p' lc_peoplestreets_resc_`p' lc_success_resc_`p'), m
				la var locuscontr_`p' "Locus of Control Index (0-24) add index of 8 questions"

		* Create second version with low and high emphasis components
			egen locuscontr_g1_`p' = rowtotal(lc_choicesfuture_resc_`p' lc_nocontrol_resc_`p' lc_bizluck_resc_`p' lc_tryhard_resc_`p' lc_planswork_resc_`p' lc_peoplestreets_resc_`p' lc_success_resc_`p'), m
				la var locuscontr_g1_`p' "Locus of control index, emphasis greater than 1" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen locuscontr_le1_`p' = rowtotal(lc_badluck_resc_`p'), m
				la var locuscontr_le1_`p' "Locus of control index, emphasis less than or equal to 1" /// See "variable construction/CBT Training Emphasis.xlsx"
			
			egen locuscontr_g15_`p' = rowtotal(lc_choicesfuture_resc_`p' lc_nocontrol_resc_`p' lc_tryhard_resc_`p' lc_planswork_resc_`p' lc_peoplestreets_resc_`p' lc_success_resc_`p'), m
				la var locuscontr_g15_`p' "Locus of control index, emphasis greater than 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen locuscontr_le15_`p' = rowtotal(lc_badluck_resc_`p' lc_bizluck_resc_`p'), m
				la var locuscontr_le15_`p' "Locus of control index, emphasis less than or equal to 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"
				
			egen locuscontr_g2_`p' = rowtotal(lc_choicesfuture_resc_`p' lc_nocontrol_resc_`p' lc_tryhard_resc_`p' lc_planswork_resc_`p' lc_success_resc_`p'), m
				la var locuscontr_g2_`p' "Locus of control index, emphasis greater than 2" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen locuscontr_le2_`p' = rowtotal(lc_badluck_resc_`p' lc_bizluck_resc_`p' lc_peoplestreets_resc_`p'), m
				la var locuscontr_le2_`p' "Locus of control index, emphasis less than or equal to 2" /// See "variable construction/CBT Training Emphasis.xlsx"
				
		}
		
	// Self Esteem 
		
	foreach p in b e {	
		 
		* Variables 
			summ se_satisfied_`p'  se_useless_`p' se_fail_`p' se_respect_`p' se_goodperson_`p' se_good4nothing_`p' se_bizwell_`p' se_notproud_`p'

		* Positive questions: Change to 0-Really Disagree 1-Disagree 2-Agree 3-Really Agree
			foreach var in se_satisfied se_goodperson se_good4nothing se_bizwell  {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'*-1+4
				la var `var'_resc_`p' "`lab' (Rescaled)"
			}
	
		* Negative question : Change to 0-Really Agree 1-Agree 2-Disagree 3-Really Disagree
			foreach var in  se_useless se_fail se_respect se_notproud  {
				local lab: var lab `var'_`p'
				gen `var'_resc_`p' = `var'_`p'-1
				la var `var'_resc_`p' "`lab'"
			}
		
		* Analyze responses
			summ se_satisfied_resc_`p'  se_useless_resc_`p' se_fail_resc_`p' se_respect_resc_`p' se_goodperson_resc_`p' se_good4nothing_resc_`p' se_bizwell_resc_`p' se_notproud_resc_`p'
			pwcorr se_satisfied_resc_`p'  se_useless_resc_`p' se_fail_resc_`p' se_respect_resc_`p' se_goodperson_resc_`p' se_good4nothing_resc_`p' se_bizwell_resc_`p' se_notproud_resc_`p'
			factor se_satisfied_resc_`p'  se_useless_resc_`p' se_fail_resc_`p' se_respect_resc_`p' se_goodperson_resc_`p' se_good4nothing_resc_`p' se_bizwell_resc_`p' se_notproud_resc_`p'
		
		* Generate self esteem index
			egen selfesteem_`p' = rowtotal(se_satisfied_resc_`p'  se_useless_resc_`p' se_fail_resc_`p' se_respect_resc_`p' se_goodperson_resc_`p' se_good4nothing_resc_`p' se_bizwell_resc_`p' se_notproud_resc_`p'), m
				la var selfesteem_`p' "Self Esteem Index (0-24) add index of 8 questions"
				
		* Create second version with low and high emphasis components
			egen selfesteem_g1_`p' = rowtotal(se_satisfied_resc_`p'  se_useless_resc_`p' se_fail_resc_`p' se_respect_resc_`p' se_goodperson_resc_`p' se_good4nothing_resc_`p' se_bizwell_resc_`p' se_notproud_resc_`p'), m
				la var selfesteem_g1_`p' "Self esteem index, emphasis greater than 1" /// See "variable construction/CBT Training Emphasis.xlsx"

			gen selfesteem_le1_`p' = .
				la var selfesteem_le1_`p' "Self esteem index, emphasis less than or equal to 1" /// See "variable construction/CBT Training Emphasis.xlsx"				

			egen selfesteem_g15_`p' = rowtotal(se_satisfied_resc_`p'  se_useless_resc_`p' se_respect_resc_`p' se_good4nothing_resc_`p' se_bizwell_resc_`p' se_notproud_resc_`p'), m
				la var selfesteem_g15_`p' "Self esteem index, emphasis greater than 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen selfesteem_le15_`p' = rowtotal(se_fail_resc_`p' se_goodperson_resc_`p'), m
				la var selfesteem_le15_`p' "Self esteem index, emphasis less than or equal to 1.5" /// See "variable construction/CBT Training Emphasis.xlsx"	

			egen selfesteem_g2_`p' = rowtotal(se_useless_resc_`p' se_respect_resc_`p' se_notproud_resc_`p'), m
				la var selfesteem_g2_`p' "Self esteem index, emphasis greater than 2" /// See "variable construction/CBT Training Emphasis.xlsx"

			egen selfesteem_le2_`p' = rowtotal(se_satisfied_resc_`p' se_fail_resc_`p' se_goodperson_resc_`p' se_good4nothing_resc_`p' se_bizwell_resc_`p'), m
				la var selfesteem_le2_`p' "Self esteem index, emphasis less than or equal to 2" /// See "variable construction/CBT Training Emphasis.xlsx"
				
		}
		/* Construct Aggregate Measure */
		foreach p in b e {
			/* Standardize personality measures */
				foreach x in impulsive neurotic rewardresp locuscontr selfesteem conscientious grit {
					local lbl : variable label `x'_`p'
					if "`p'" == "b" {
						sum `x'_`p'
						gen `x'std_`p' = (`x'_`p'-r(mean))/r(sd)
					}
					if "`p'" == "e" {
						sum `x'_`p' if round==1
						gen `x'std_`p' = (`x'_`p'-r(mean))/r(sd) if round==1
						sum `x'_`p' if round==5
						replace `x'std_`p' = (`x'_`p'-r(mean))/r(sd) if round==5
					}
					
					replace `x'std_`p'=. if `x'_`p'==.
					la var `x'std_`p' "`lbl' (Z-Score)"
					
				}
			/* Rescale personality measures that are negative */
				foreach x in impulsive neurotic rewardresp {
					gen `x'std_resc_`p' = -`x'std_`p'
					la var `x'std_resc_`p' "Rescaled: `: var lab `x'std_`p''"
				}	
			egen personalitystd_`p' = rowmean(impulsivestd_resc_`p' rewardrespstd_resc_`p' conscientiousstd_`p' gritstd_`p')
				if "`p'" == "b" {
					qui sum personalitystd_`p' 
					qui replace personalitystd_`p' = (personalitystd_`p'-r(mean))/r(sd)
				}
				if "`p'" == "e" {
					qui sum personalitystd_`p' if round==1
					qui replace personalitystd_`p' = (personalitystd_`p'-r(mean))/r(sd) if round==1
					qui sum personalitystd_`p' if round==5
					qui replace personalitystd_`p' = (personalitystd_`p'-r(mean))/r(sd) if round==5
				}
				
				
				la var personalitystd_`p' "Standardized Index of Personality Measures"
		}
		
		/* Construct aggregate measure with only high/low emphasis */
		foreach z in g1 g15 g2 le1 le15 le2 {
			/* Standardize personality measures */
				foreach x in impulsive  rewardresp conscientious grit {
					local lbl : variable label `x'_`z'_e
					egen `x'std`z'_e = std(`x'_`z'_e)
					replace `x'std`z'_e=. if `x'_`z'_e==.
					la var `x'std`z'_e "`lbl' (Z-Score)"
					
				}
			/* Rescale personality measures that are negative */
				foreach x in impulsive rewardresp {
					gen `x'std`z'_resc_e = -`x'std`z'_e
					la var `x'std`z'_resc_e "Rescaled: `: var lab `x'std`z'_e'"
				}	
			egen personalitystd`z'_e = rowmean(impulsivestd`z'_resc_e rewardrespstd`z'_resc_e conscientiousstd`z'_e gritstd`z'_e)
				sum personalitystd`z'_e
				qui replace personalitystd`z'_e = (personalitystd`z'_e-r(mean))/r(sd)
				la var personalitystd`z'_e "Standardized Index of Personality Measures (restricted emphasis - `z')"		
		
		}
		
** COGNITIVE MEASURES **

	foreach p in b e {		
			
	// Cognitive Self Control

		// Arrows Games
		
			* Variables 
				summ g4bm_`p' g4bs_`p' g4bms_`p' g4dm_`p' g4ds_`p' g4dms_`p' g4fm_`p' g4fs_`p' g4fms_`p' g4a_`p' g4c_`p' g4e_`p'
 
			* Number of sec to complete each arrows games

				gen A_1timesec_`p' = g4bm_`p'*60 + g4bs_`p' + g4bms_`p'/1000
					la var A_1timesec_`p' "Arrow 1: Time (Sec)"
				
				gen A_2timesec_`p' = g4dm_`p'*60 + g4ds_`p' + g4dms_`p'/1000
					la var A_2timesec_`p' "Arrow 2: Time (Sec)"
				
				gen A_3timesec_`p' = g4fm_`p'*60 + g4fs_`p' + g4fms_`p'/1000
					la var A_3timesec_`p' "Arrow 3: Time (Sec)"
				
			* Number of errors for each arrow games
			
				gen A_1error_`p' = g4a_`p'
					la var A_1error_`p' "Arrow 1: Errors"
				
				gen A_2error_`p' = g4c_`p' 
					la var A_2error_`p' "Arrow 2: Errors"
				
				gen A_3error_`p' = g4e_`p'
					la var A_3error_`p' "Arrow 3: Errors"
				
			* Z-score (by phase and round)
			
				foreach v in A_1timesec A_2timesec A_3timesec A_1error A_2error A_3error {
					gen `v'score_`p'=.
					foreach phase in 1 2 3 {
						foreach round in 1 2 3 4 5 6 {	
							egen `v'_temp = std(`v'_`p') if p`phase'==1 & r`round'==1
							replace `v'score_`p' = `v'_temp if p`phase'==1 & r`round'==1
							drop `v'_temp
						}
					}
				}

			* Arrow baseline, inhibition and switching
				
				* Arrow baseline is z(seconds Arrow 1) + z(errors Arrow 1)
					gen arrow_baseline_`p' = A_1timesecscore_`p' + A_1errorscore_`p'

				* Arrow inhibition is [z(seconds Arrow 2) + z(errors Arrow 2)] �[ z(seconds Arrow 1) + z(errors Arrow 1)]
					gen arrow_inhibition_`p' = [A_2timesecscore_`p' + A_2errorscore_`p' ] - [A_1timesecscore_`p' + A_1errorscore_`p']

				* Arrow switching is [z(seconds Arrow 3 )+ z(errors Arrow 3)] �[ z(seconds Arrow 2) + z(errors Arrow 2)]
					gen arrow_switching_`p' = [A_3timesecscore_`p' + A_3errorscore_`p'] - [A_1timesecscore_`p' + A_1errorscore_`p' + A_2timesecscore_`p' + A_2errorscore_`p']
				
				* Make negative (so higher=better)
					foreach x in arrow_baseline_`p' arrow_inhibition_`p' arrow_switching_`p' {
						replace `x'=-`x'
					}	
				
				* Z-scores (by phase and round)
				foreach v in arrow_baseline arrow_inhibition arrow_switching {
					gen `v'_score_`p'=.
					foreach phase in 1 2 3 {
						foreach round in 1 2 3 4 5 6 {	
							egen `v'_temp = std(`v'_`p') if p`phase'==1 & r`round'==1
							replace `v'_score_`p' = `v'_temp if p`phase'==1 & r`round'==1
							drop `v'_temp
							}
						}
					la var `v'_score_`p' "`v'_`p' Z-Score"
					}
			
			bysort phase round: summ arrow_baseline_score_`p' arrow_inhibition_score_`p' arrow_switching_score_`p'

			
	// PUZZLE
 
		* Seconds to do the puzzle
			
			gen g2cmtos_`p' = g2cm_`p'*60
			gen g2cmstos_`p' = g2cms_`p'/1000
		 
			egen puzzletimesec_`p' = rowtotal (g2cmtos_`p' g2cs_`p' g2cmstos_`p')
			replace puzzletimesec_`p' = . if g2cm_`p' ==. & g2cs_`p' ==.
			/* Cap at 5 minutes */
			replace puzzletimesec_`p' = 300 if puzzletimesec_`p'>300 & !missing(puzzletimesec_`p')
			drop g2cmtos_`p' g2cmstos_`p'
				la var puzzletimesec_`p' "Puzzle: Time to finish the puzzle (sec)"
	 
		* Puzzle score 
			* (we give a penalty of 5 min to the people that finsish the puzzle before 5min but got it wrong.
		
			gen puzzletimesecpen_`p' = puzzletimesec_`p'
			replace puzzletimesecpen_`p' = puzzletimesecpen_`p' + 300 if puzzletimesec_`p'<300 & g2b_`p'==0
				la var puzzletimesecpen_`p' "Puzzle: Time to finish the puzzle (sec) (+penalty)"
	
	// MAZE
			
			egen mazetottime_`p' = rowtotal (g3m1esecstd_`p' g3m2esecstd_`p')
			replace mazetottime_`p' =. if g3m1esecstd_`p'==. & g3m2esecstd_`p'==.
				la var mazetottime_`p' "Maze: Total Time M1 and M2 (sec)"
			 
	 // LITERACY
 
		replace g6a_b=0 if g6a_b==. & g9a_b!=. & p3==1
		replace g6b_b=0 if g6b_b==. & g9a_b!=. & p3==1
 
		gen nbcorrectword_`p' = g6a_`p' - g6b_`p'
			la var nbcorrectword_`p' "Lit: Nb of correct words"

		gen literacy_`p' = 0 if nbcorrectword_`p' == 0
		replace literacy_`p' = 1 if nbcorrectword_`p' >0 & nbcorrectword_`p'<45
		replace literacy_`p' = 2 if nbcorrectword_`p' >=45 & nbcorrectword_`p'!=.
			la var literacy_`p'	"Lit: Literacy Index"
		
		gen highlit_`p' = (literacy_`p'==2) if literacy_`p'!=.
			la var highlit_`p' "Lit: 1 if high literate"
			
	}
	

** WORKING MEMORY **				

	// Digit Recall 

		foreach p in b e {

		// Span Index

			gen fordigscore_`p' = .
				la var fordigscore_`p' "Forward Digit Score"
			
			* Version 1 (p1_b and p1_e3wks)
			replace fordigscore_`p' = 8 if digtest8_1v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 7 if digtest7_1v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 6 if digtest6_2v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 5.5 if digtest6_1v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 5 if digtest5_2v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 4.5 if digtest5_1v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 4 if digtest4_2v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 3.5 if digtest4_1v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 3 if digtest3_2v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 2.5 if digtest3_1v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 2 if digtest2_1v1_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 0 if digtest2_1v1_`p' == 0 & fordigscore_`p'==.
			
			* Version 2
			replace fordigscore_`p' = 9 if digtest9_2v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 9 if digtest9_1v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 8 if digtest8_2v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 8 if digtest8_1v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 7 if digtest7_2v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 7 if digtest7_1v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 6 if digtest6_2v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 6 if digtest6_1v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 5 if digtest5_2v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 5 if digtest5_1v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 4 if digtest4_2v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 4 if digtest4_1v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 3 if digtest3_2v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 3 if digtest3_1v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 2 if digtest2_2v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 2 if digtest2_1v2_`p' == 1 & fordigscore_`p'==.
			replace fordigscore_`p' = 0 if digtest2_1v2_`p' == 0 & digtest2_1v2_`p' == 0 & fordigscore_`p'==.
			
		
		// Working memory index
			
			gen backdigscore_`p' = .
				la var backdigscore_`p' "Backward Digit Score"
			
			* Version1 
			replace backdigscore_`p' = 6 if digopptest6_2v1_`p'==1 & backdigscore_`p'==.
			replace backdigscore_`p' = 5.5 if digopptest6_1v1_`p'==1 & backdigscore_`p'==.
			replace backdigscore_`p' = 5 if digopptest5_2v1_`p'==1 & backdigscore_`p'==.
			replace backdigscore_`p' = 4.5 if digopptest5_1v1_`p'==1 & backdigscore_`p'==.
			replace backdigscore_`p' = 4 if digopptest4_2v1_`p'==1 & backdigscore_`p'==.
			replace backdigscore_`p' = 3.5 if digopptest4_1v1_`p'==1 & backdigscore_`p'==.
			replace backdigscore_`p' = 3 if digopptest3_2v1_`p'==1 & backdigscore_`p'==.
			replace backdigscore_`p' = 2.5 if digopptest3_1v1_`p'==1 & backdigscore_`p'==.
			replace backdigscore_`p' = 2 if digopptest2_1v1_`p'==1 & backdigscore_`p'==.
			replace backdigscore_`p' = 0 if digopptest2_1v1_`p'==0 & digopptest3_1v1_`p'==0
			
			* Version 2
			replace backdigscore_`p' = 8 if digopptest8_2v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 8 if digopptest8_1v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 7 if digopptest7_2v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 7 if digopptest7_1v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 6 if digopptest6_2v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 6 if digopptest6_1v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 5 if digopptest5_2v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 5 if digopptest5_1v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 4 if digopptest4_2v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 4 if digopptest4_1v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 3 if digopptest3_2v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 3 if digopptest3_1v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 2 if digopptest2_2v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 2 if digopptest2_1v2_`p' == 1 & backdigscore_`p'==.
			replace backdigscore_`p' = 0 if digopptest2_1v2_`p' == 0 & digopptest2_2v2_`p' == 0 & backdigscore_`p'==.
			
		// Working Memory and Attention Span Index

			gen workingmemscore_`p' = fordigscore_`p' - backdigscore_`p'
				la var workingmemscore_`p' "Working Mem Score"
			 
			egen workingmemindex_`p' =std(workingmemscore_`p')
				la var workingmemindex_`p' "Working Men Index Mean 0, Sd 1"
			
			gen attentionspanindex_`p' = fordigscore_`p'
				la var attentionspanindex_`p' "Span Index"
				
		}
	
		* Frog

			egen frogillmove_b = rowtotal(g5g1g_b g5g2g_b g5g3g_b g5g4g_b g5g5g_b)
			replace frogillmove_b = . if g5g1g_b ==. & g5g2g_b==. & g5g3g_b==. & g5g4g_b==. & g5g5g_b==. 
				la var frogillmove_b "Frog: Nb of illegal move"
			
			gen frogillmoveavg_b = frogillmove_b/5
				la var frogillmoveavg_b "Frog: Nb of illegal move (total / 5)"
 

			// Time per-move ratio: Total completion times across all items administered/total number of moves across all items administered. 
				// We calculate for each games and then average
				
				forval i = 1/5 {
					gen frog`i'timepermove_b =	g5g`i'esec_b / g5g`i'f_b+ g5g`i'g_b
						la var frog`i'timepermove_b "Frog: Time per Move F`i'"
				}		
					
				gen frogtimepermove_b = (frog1timepermove_b + frog2timepermove_b +  frog3timepermove_b + frog4timepermove_b + frog5timepermove_b)/5
					la var frogtimepermove_b "Frog: Time per Move (sec) average across frog games"
				
				 
				foreach var in  frog1timepermove frog2timepermove frog3timepermove frog4timepermove frog5timepermove frogtimepermove {
					egen `var'std_b =std(`var'_b)
				}
					
				
			// Move Accuracy ratio: Total number of moves across all items administered/total number of minimum moves required across all items administered
				
				gen frog1moveaccratio_b = (g5g1f_b + g5g1g_b)/2
					la var frog1moveaccratio_b "Frog: Move accuracy Ratio F1"
				
				gen frog2moveaccratio_b = (g5g2f_b + g5g2g_b)/3
					la var frog2moveaccratio_b "Frog: Move accuracy Ratio F2"
				
				gen frog3moveaccratio_b = (g5g3f_b + g5g3g_b)/4
					la var frog3moveaccratio_b "Frog: Move accuracy Ratio F3"
				
				gen frog4moveaccratio_b = (g5g4f_b + g5g4g_b)/5
					la var frog4moveaccratio_b "Frog: Move accuracy Ratio F4"
				
				gen frog5moveaccratio_b = (g5g5f_b + g5g5g_b)/7
					la var frog5moveaccratio_b "Frog: Move accuracy Ratio f5"
				
				gen frogmoveaccratio_b = (frog1moveaccratio_b + frog2moveaccratio_b + frog3moveaccratio_b +frog4moveaccratio_b+ frog5moveaccratio_b)/5
					la var frogmoveaccratio_b "Frog: Move accuracy Ratio"

				foreach var in  frogmoveaccratio frog1moveaccratio frog2moveaccratio frog3moveaccratio frog4moveaccratio frog5moveaccratio {
					egen `var'std_b =std(`var'_b)
				}	
				
			// DKEFS Score
		 
				// Frog 1
					gen frog1score_b =  2 if g5g1f_b==2
					replace frog1score_b =  1 if g5g1f_b>2 & g5g1f_b!=. & g5g1d_b ==1
					replace frog1score_b = 0 if g5g1d_b==0
						la var frog1score_b "Frog: score F1"
					
				// Frog 2	
					gen frog2score_b = 3 if g5g2f_b ==3
					replace frog2score_b = 2 if g5g2f_b ==4
					replace frog2score_b = 1 if g5g2f_b > 4 & g5g2f_b !=. & g5g2d_b==1
					replace frog2score_b = 0 if g5g2d_b==0
						la var frog2score_b "Frog: score F2"
						
				// Frog 3 . One survey nb of move is 3 when the mininmum is 4. For now we count it as 4	
					gen frog3score_b = 3 if g5g3f_b == 4 | g5g3f_b==3
					replace frog3score_b = 2 if g5g3f_b == 5
					replace frog3score_b = 1 if g5g3f_b >5 & g5g3f_b!=. & g5g3d_b==1
					replace frog3score_b = 0 if g5g3d_b==0
						la var frog3score_b "Frog: score F3"
					
				// Frog 4. 2 people said 4 when the mininmun is 5. For now we count them as 5
					gen frog4score_b = 4 if g5g4f_b == 5 | g5g4f_b ==4
					replace frog4score_b = 3 if g5g4f_b == 6
					replace frog4score_b = 2 if g5g4f_b == 7
					replace frog4score_b = 1 if g5g4f_b > 7 & g5g4f_b!=. & g5g4d_b==1
					replace frog4score_b = 0 if g5g4d_b==0
						la var frog4score_b "Frog: score F4"
					
				// Frog 5 6 people said 5 or 6 when the minimum is 7
					gen frog5score_b = 4 if g5g5f_b == 7
					replace frog5score_b = 3 if g5g5f_b ==8
					replace frog5score_b = 2 if g5g5f_b ==9
					replace frog5score_b = 1 if g5g5f_b >9 & g5g5f_b!=. & g5g5d_b==1
					replace frog5score_b = 0 if g5g5d_b==0
						la var frog5score_b "Frog: score F5"
			
				// Total and avg score 
					egen frogscoretot_b = rowtotal (frog1score_b frog2score_b  frog3score_b frog4score_b frog5score_b)
						la var frogscoretot_b "Frog: Total Score"
						
					gen frogscoreavg_b = frogscoretot_b/5
						la var frogscoreavg_b "Frog: Avg Score"

	
 ** INTERMEDIATE OUTCOMES **
 
	
	// SCHOOL 
 
	// HOMELESSNESS 
	
		* v1: 12m p1_b only, dropped forever
		* v2 4w  p1_e3wks and 
		* v3 2w 5m 7m 12m 2w 2w2w 13m p3_e2w p3_e5w
		
		* Endline 4w (p1_e3wks) 2w (5m 7m 12m 2w 2w2w 13m 2w 5w)
			foreach x in sleepstreet4w sleepstreet2w {
				gen `x'dys_e = `x'amt_e if `x'amtunit_e ==1
				replace `x'dys_e = `x'amt_e*7 if `x'amtunit_e ==2
				replace `x'dys_e = 0 if  `x'dys_e ==. & `x'_e ==0
				move `x'dys_e `x'amt_e
			}	
		
		* Baseline 4w: p3_b p2_b 
			foreach x in sleepstreet4w {
				gen `x'dys_b = `x'amt_b if `x'amtunit_b ==1
				replace `x'dys_b = `x'amt_b*7 if `x'amtunit_b ==2
				replace `x'dys_b = 0 if  `x'dys_b ==. & `x'_b ==0
				move `x'dys_b `x'amt_b
			}	
		
		* Baseline 12m: p1_b 
			foreach x in sleepstreet12m {
				gen `x'dys_b = `x'amt_b if `x'amtunit_b ==1
				replace `x'dys_b = `x'amt_b*7 if `x'amtunit_b ==2
				replace `x'dys_b = `x'amt_b*12 if `x'amtunit_b ==3
				replace `x'dys_b = `x'amt_b*365 if `x'amtunit_b ==4
				replace `x'dys_b = 0 if  `x'dys_b ==. & `x'_b ==0
				move `x'dys_b `x'amt_b
			}	
		 
		* Replace sleepstreetnow_e with 0 when missing because of the skip
			replace sleepstreetnow_e= 0 if sleepstreet2w_e ==0 & sleepstreetnow_e==.  
			replace sleepstreetnow_e= 0 if sleepstreet4w_e ==0 & sleepstreetnow_e==. 
			
			replace sleepstreetnow_b= 0 if sleepstreet12m_b ==0 & p1==1
		 
		* Visually check that everything looks fine
			sum sleepstreetnow_e sleepstreet4w_e sleepstreet4wdys_e if p1_e3wks ==1
			sum sleepstreetnow_e sleepstreet2w_e sleepstreet2wdys_e if p1_e5m ==1
			sum sleepstreetnow_e sleepstreet2w_e sleepstreet2wdys_e if p1_e7m ==1
			sum sleepstreetnow_e sleepstreet2w_e sleepstreet2wdys_e if p1_e12m ==1
			sum sleepstreetnow_e sleepstreet2w_e sleepstreet2wdys_e if p1_e13m ==1
			sum sleepstreetnow_e sleepstreet2w_e sleepstreet2wdys_e if p2_e2wks ==1
			sum sleepstreetnow_e sleepstreet2w_e sleepstreet2wdys_e if p2_e2w2w ==1
			sum sleepstreetnow_e sleepstreet2w_e sleepstreet2wdys_e if p2_e12m ==1
			sum sleepstreetnow_e sleepstreet2w_e sleepstreet2wdys_e if p3_e2w ==1
			sum sleepstreetnow_e sleepstreet2w_e sleepstreet2wdys_e if p3_e5w ==1
			
			sum sleepstreetnow_b  sleepstreet12m_b sleepstreet12mdys_b if  surveyed_p1_r1_b ==1
			sum sleepstreetnow_b sleepstreet4w_b sleepstreet4wdys_b if  surveyed_p2_r1_b ==1
			sum sleepstreetnow_b sleepstreet4w_b sleepstreet4wdys_b if  p3 ==1
			
			replace sleepstreet4wdys_e=sleepstreet4wamt_e if sleepstreet4wdys_e>28
			replace sleepstreet4wdys_b=sleepstreet4wamt_b if sleepstreet4wdys_b>28
			replace sleepstreet4wdys_b=28 if sleepstreet4wdys_b>28
			replace sleepstreet2wdys_e=sleepstreet2wamt_e if sleepstreet2wdys_e>14
			replace sleepstreet2wdys_e=14 if sleepstreet2wdys_e>14
			replace sleepstreet12mdys_b=sleepstreet12mamt_b if sleepstreet12mdys_b>365
				
		
		* Generate Homeless Dummy
			gen homeless_e = sleepstreetnow_e 
				la var homeless_e "Is sleeping on the streets now"
		
			gen  homeless_b  = sleepstreetnow_b
				la var homeless_b "Is sleeping on the streets now"
		 
		* Harmonize endline 2w and 4w
			replace sleepstreet2wdys_e  = sleepstreet4wdys_e /2 if p1_e3wks ==1
				la var sleepstreet2wdys_e "Number of days slept on the streets (2w)"
		 
		
	// APPEARANCE 
 
		foreach p in b e {
	 
			gen clothescondqual_`p' = (clothescond_`p'==1)
				la var clothescondqual_`p' "1 if clothes in good repair"
			
			gen cleanfacequal_`p' = (cleanface_`p'==1)
				la var cleanfacequal_`p' "1 if face is clean"
				
			gen hairqual_`p' = (hair_`p'==1)
				la var hairqual_`p' "1 if hair are cut low"
				
			gen fingernailsqual_`p' = (fingernails_`p'==1)
				la var fingernailsqual_`p' "1 if finger are clean"
				
			gen breathqual_`p' = (breath_`p'==1) 
				la var breathqual_`p' "1 if breathe quality"
				
			egen apparencequalindex_`p' = rowtotal (clothescondqual_`p' cleanfacequal_`p' hairqual_`p' fingernailsqual_`p' breathqual_`p')
				la var apparencequalindex_`p' "Quality of the appearance index (ADD GOOD) (0-5)"
		
		}		
		
		
	// FUNNY BUSINESS WITH THE PHASE 2 TP LUCKY TICKET 

		* CASH GRANT  General Impression about Tricherie  -- Whole Sample 
			sum lottogrntanysmallhelp_e  lottogrntinfl_e lottogrntcrrptn_e lottogrntfair_e if p2_e2w2w
			
		* TP General Impression about Tricherie -- Whole Sample  
			sum lottotpanysmallhelp_e  lottotpcrrptn_e  lottotpfair_e lottotpinfl_e 
			 			 
			ta lottotpanysmallhelpnum_e if  lottotpanysmallhelp_e==1 & p2_e2w2w==1
			ta lottotpcrrptnhow_e if  lottotpcrrptn_e==1 & p2_e2w2w==1
			ta lottotpinflhow_e if  lottotpinfl_e==1 & p2_e2w2w==1
 
		* TP Respondent got some kind of help in drawing the ticket  -- Whole Sample (324)
	 
			* Respondent drew unlucky ticket and then could draw again: lottotpselectdrawagain lottotpnoselectdrawagain
				gen lottotpdrawagain_e =  lottotpselectdrawagain_e  if p2_e2w2w==1 & lottotpselect_e ==1
				replace lottotpdrawagain_e =  lottotpnoselectdrawagain_e  if p2_e2w2w==1 & lottotpselect_e ==0
					la var lottotpdrawagain_e "Respondent could draw again"
							
			* Respondent could see inside the jar : lottotpselectseesmall lottotpnoselectseesmall
				gen lottotpseesmall_e =  lottotpselectseesmall_e  if p2_e2w2w==1 & lottotpselect_e ==1
				replace lottotpseesmall_e =  lottotpnoselectseesmall_e  if p2_e2w2w==1 & lottotpselect_e ==0
					la var lottotpseesmall_e "Respondent could see small inside the jar"	
				
			
			* Respondent could other kind of help : lottotpselectothhelp lottotpnoselectothhelp
				gen lottotpothhelp_e =  lottotpselectothhelp_e  if p2_e2w2w==1 & lottotpselect_e ==1
				replace lottotpothhelp_e =  lottotpnoselectothhelp_e  if p2_e2w2w==1 & lottotpselect_e ==0
					la var lottotpothhelp_e "Respondent got other small help"	
			
			sum lottotpothhelp_e lottotpselectothhelp_e lottotpnoselectothhelp_e if p2_e2w2w
			sum lottotpseesmall_e lottotpselectseesmall_e lottotpnoselectseesmall_e if p2_e2w2w
			sum lottotpdrawagain_e  lottotpselectdrawagain_e  lottotpnoselectdrawagain_e if p2_e2w2w
			
		
			tab1 lottotpselectothhelphow_e lottotpnoselectothhelphow_e if lottotpothhelp_e==1 
	
		* TP Respondent Lost Lucky tix but got into the tp -- Only Selected People
			
			* Respondent feels that it could influence the assistant : lottotpselectinfl
			sum lottotpselectinfl_e if p2_e2w2w ==1 & lottotpselect_e ==1
		
			* Respondent drew unlucky ticket but was selected : lottotpselectwithoutwin
			sum lottotpselectwithoutwin_e if p2_e2w2w ==1 & lottotpselect_e ==1
			
			* Respondent drew unlucky ticket but got his ticket switched : lottotpselectswitch
			sum lottotpselectswitch_e if p2_e2w2w ==1 & lottotpselect_e ==1

		* TP Respondent Won the lucky tix but didnt got in the tp-- Only Not Selected People  
		
			* Respondent was prevented from winning : 
			sum lottotpnoselectpreventwin_e if p2_e2w2w==1 & lottotpselect_e ==0

			* Respondent drew the lucky ticket but was not selected for the tp : lottotpnoselectwithwin
			sum lottotpnoselectwithwin_e if p2_e2w2w==1 & lottotpselect_e ==0
  
** ALIVE LADDERS **		
	
	// ALive Ladders
		
		* BASELINE (p2)
		tab1  aliveage40_b aliveage45_b aliveage50_b aliveage55_b aliveage60_b aliveage65_b aliveage70_b aliveage75_b aliveage80_b aliveage85_b aliveage90_b aliveage95_b aliveage100_b if surveyed_p2_r1_b==1 
		 
		gen aliveladder_b = 100 if aliveage100_b ==1 &  p2==1
		replace aliveladder_b = 95 if aliveage95_b ==1 & aliveladder_b==. &  p2==1
		replace aliveladder_b = 90 if aliveage90_b ==1 & aliveladder_b==.  & p2==1
		replace aliveladder_b = 85 if aliveage85_b ==1 & aliveladder_b==. & p2==1
		replace aliveladder_b = 80 if aliveage80_b ==1 & aliveladder_b==. & p2==1
		replace aliveladder_b = 75 if aliveage75_b ==1 & aliveladder_b==. & p2==1
		replace aliveladder_b = 70 if aliveage70_b ==1 & aliveladder_b==. & p2==1
		replace aliveladder_b = 65 if aliveage65_b ==1 & aliveladder_b==. & p2==1
		replace aliveladder_b = 60 if aliveage60_b ==1 & aliveladder_b==. & p2==1
		replace aliveladder_b = 55 if aliveage55_b ==1 & aliveladder_b==. & p2==1
		replace aliveladder_b = 50 if aliveage50_b ==1 & aliveladder_b==. & p2==1
		replace aliveladder_b = 45 if aliveage45_b ==1 & aliveladder_b==. & p2==1
		replace aliveladder_b = 40 if aliveage40_b ==1 & aliveladder_b==. & p2==1

	 	ta aliveladder_b if surveyed_p2_r1_b==1 
		
 
 ** HEALTH **		

		gen disabledlostarm_b =(disabledspecify_b_1==1) if disabled_b!=.
		replace disabledlostarm_b = 1 if (disabledspecifyoth_b=="Sorter left arm"  | disabledspecifyoth_b=="3 fingers off with broken left hand"  | disabledspecifyoth_b=="Bullet passed through the arm causing mad function of the hand." |  disabledspecifyoth_b=="Finger got broken before and cannot function now" )
		replace disabledspecifyoth_b = "" if disabledspecifyoth_b=="Sorter left arm"  | disabledspecifyoth_b=="3 fingers off with broken left hand"  | disabledspecifyoth_b=="Bullet passed through the arm causing mad function of the hand." |  disabledspecifyoth_b=="Finger got broken before and cannot function now" 
			la var disabledlostarm_b "Disabled: Lost Arm"
	 
		gen disabledlostleg_b =(disabledspecify_b_1==2) if disabled_b!=.
		replace disabledlostleg_b = 1 if  disabledspecifyoth_b=="Rocket  mark on leg painful"  | disabledspecifyoth_b=="One  leg disable from injection"  |  disabledspecifyoth_b=="Using wheel chair as two legs are ineffective" | disabledspecifyoth_b=="Toe cut"
		replace disabledspecifyoth_b = "" if  disabledspecifyoth_b=="Rocket  mark on leg painful"  | disabledspecifyoth_b=="One  leg disable from injection"  |  disabledspecifyoth_b=="Using wheel chair as two legs are ineffective" | disabledspecifyoth_b=="Toe cut"
			la var disabledlostleg_b "Disabled: Lost Leg"

		gen disableddeformation_b =(disabledspecify_b_1==4) if disabled_b!=.
			la var disableddeformation_b "Disabled: Deformation "
		
		gen disabledblind_b =(disabledspecify_b_1==5 ) if disabled_b!=.
		replace disabledblind_b =1 if disabledspecifyoth_b=="  left eye problem" | disabledspecifyoth_b=="Lost  right eye " | disabledspecifyoth_b=="One eyes effected" | disabledspecifyoth_b=="On of the eyes blind"  | disabledspecifyoth_b=="Right  eye can't see" 
		replace disabledspecifyoth_b = "" if disabledspecifyoth_b=="  left eye problem" | disabledspecifyoth_b=="Lost  right eye " | disabledspecifyoth_b=="One eyes effected" | disabledspecifyoth_b=="On of the eyes blind"  | disabledspecifyoth_b=="Right  eye can't see" 
			la var disabledblind_b "Disabled: Blind"
	 
		gen disableddeaf_b=(disabledspecify_b_1==6) if disabled_b!=.
			la var disableddeaf_b "Disabled: Deaf/Hearing "
		 
		gen disabledother_b =(disabledspecify_b_1==7) if disabled_b!=.
		replace disabledother_b =1 if disabledspecifyoth_b=="Serious heart problem" |  disabledspecifyoth_b=="Suffers from cold."  |  disabledspecifyoth_b=="Serious headake"  |disabledspecifyoth_b=="Pains in the bones" | disabledspecifyoth_b=="Took  operation" | disabledspecifyoth_b=="Took  operation on stomach" | disabledspecifyoth_b=="Wonds in the ribs"   |disabledspecifyoth_b=="sometimes falls off " | disabledspecifyoth_b=="Tooth ill and stomach ill"  | disabledspecifyoth_b=="Stoma h pain" | disabledspecifyoth_b=="Stomach problem" | disabledspecifyoth_b=="Lost four teeth"  
		replace disabledother_b =1 if  disabledspecify_b_1 ==96 & disabledlostarm_b ==0 & disabledlostleg_b ==0 & disableddeformation_b ==0 & disabledblind_b ==0 & disableddeaf_b==0 &  disabledother_b ==0
		replace disabledother_b =1 if disabledspecifyoth_b=="Arm sprung before" | disabledspecifyoth_b=="Foot hearting" | disabledspecifyoth_b=="HE HAS A SOUU HE HAS A SOUL ON HIS LEG THAT WAS GOTTEN WHEN HE STEP ON AFRICAN MEDICINE IN THE INTERIOR"   | disabledspecifyoth_b=="Hydro-seed" | disabledspecifyoth_b=="Karterial in the eye"  | disabledspecifyoth_b=="Spinal cord sprung before"  | disabledspecifyoth_b=="Suffering from pah(from the anus)"
			la var disabledother_b "Disabled: Minor"
 
 
 ** WAR EXPERIENCES **
	
	foreach x in refugee displaced { 
		gen `x'years =  `x'x_b if `x'xunit_b ==4
		replace `x'years =  `x'x_b/12 if `x'xunit_b ==3
		replace `x'years =  `x'x_b/52 if `x'xunit_b ==2
		replace `x'years =  `x'x_b/365 if `x'xunit_b ==1
		move `x'years `x'x_b
	}	
 			  
 ** PRESENTATION AT ENDLINE **
 
qui gen shoecond_resc_e = shoecond_e if shoecond_e!=6
	qui replace shoecond_resc_e = 5 - shoecond_resc_e
	la def shoe1 0 "Barefoot" 1 "Slippers" 2 "Shoes in poor repair" 3 "Shoes, dirty, in good repair" 4 "Shoes, clean, in good repair"
	la val shoecond_resc_e shoe1
	la var shoecond_resc_e "Shoe quality at endline (0-4; Positive: Good)"

qui gen breath_resc_e = (breath_e == 1 | breath_e == 2) if !missing(breath_e)
	la var breath_resc_e "Breath at endline (0-1; Positive: Good)"
	
qui gen clothescond_resc_e = 3- clothescond_e
	la var clothescond_resc_e "Clothing quality at endline (0-2; Positive: Good)"
	
qui gen cleanface_resc_e = 3- cleanface_e
	la var cleanface_resc_e "Cleanliness of face at endline (0-2; Positive: Good)"
	
qui gen hair_resc_e = 3- hair_e
	la var hair_resc_e "Cleanliness of hair at endline (0-2; Positive: Good)"
	
qui gen fingernails_resc_e = 3- fingernails_e
	la var fingernails_resc_e "Cleanliness of fingernails at endline (0-2; Positive: Good)"

	foreach x in shoecond_resc_e breath_resc_e clothescond_resc_e cleanface_resc_e hair_resc_e fingernails_resc_e {
		qui sum `x'
		qui gen Z_`x' = (`x' - r(mean))/r(sd)
	}
	qui egen appearanceindex_e = rowtotal(Z_*), m
	qui sum appearanceindex_e
	qui replace appearanceindex_e = (appearanceindex_e-r(mean))/r(sd)
	la var appearanceindex_e "Standardized index of appearance at endline"
	
	drop Z_*
	
	
	
	
** CRIME VICTIMIZATION **

foreach x in victimhouserob3m victimtheft3m victimhouserob4w victimtheft4w {
	gen `x'_resc_e = 1- `x'_e
}
la var victimhouserob3m_resc_e "Victim of home robbery in past 3 months"
la var victimtheft3m_resc_e "Victim of theft in past 3 months"
la var victimhouserob4w_resc_e "Victim of home robbery in past 4 weeks"
la var victimtheft4w_resc_e "Victim of theft in past 4 weeks"

	foreach x in victimhouserob4w_resc_e victimtheft4w_resc_e {
		qui sum `x'
		qui gen Z_`x' = (`x' - r(mean))/r(sd)
	}		
 	qui egen victimizationindex_e = rowtotal(Z_*), m
	qui sum victimizationindex_e
	qui replace victimizationindex_e = (victimizationindex_e-r(mean))/r(sd)
	la var victimizationindex_e "Standardized index of victimization"
	
	drop Z_*

	qui gen victimany_e = (victimhouserob4w_resc_e==1)| (victimtheft4w_resc_e==1) if !missing(victimhouserob4w_resc_e) | !missing(victimtheft4w_resc_e)
	la var victimany_e "Victim of Robbery or Theft"
		
** GRANT SPENDING **
 
* Clean errors in phase 1 

	* Duplicates 
	
		* Some respondent obviously answer 3 times the same thing
		
			foreach var of varlist grantuse2*_e grantuse3*_e {
				capture confirm string variable `var'
				if !_rc {
					replace `var' = "." if partid == 74652909 | partid == 74232493 | partid == 74315200 | partid == 74559520 | partid == 74568157 | partid == 74470010 | partid == 74315200 | partid == 74559520 | partid == 74568157| partid == 74652909
				}
				
				else {
				replace `var' = . if partid == 74652909 | partid == 74232493 | partid == 74315200 | partid == 74559520 | partid == 74568157 | partid == 74470010 | partid == 74315200 | partid == 74559520 | partid == 74568157| partid == 74652909
					
				}
			}
			
		* Some respondent obviously answer 2 times the same thing (first and second answer) (these people have grantuse3 deleted in loop below once it's moved to grantuse2)
			foreach x in amt amtunit	savedwhy1	savedwhy2	savedwhyoth	boughtspecify	boughtwhy	boughtforbiz	boughtforoth	othspecify {
					replace grantuse2`x'_e = grantuse3`x'_e if partid == 57729444 |partid == 74176305 |partid == 74232493 |partid == 74652235 |partid == 74643781 |partid == 74307048 |partid == 74304088 
				}
				
				
				replace grantuse2_e= grantuse3_e if partid == 57729444 |partid == 74176305 |partid == 74232493 |partid == 74652235 |partid == 74643781 |partid == 74307048 |partid == 74304088
				
			
				
		
		* Some respondent obviously answer 2 times the same thing (second and third answer)
			foreach var of varlist grantuse3*_e {
				capture confirm string variable `var'
				if !_rc {
					replace `var' = "." if partid == 74648201 | partid == 57729444 |partid == 74176305 |partid == 74232493 |partid == 74652235 |partid == 74643781 |partid == 74307048 |partid == 74304088 |partid == 74469795 |partid == 74315977 |partid == 74240721 |partid == 74226980 |partid == 74648201 | partid==74478203 
				}
				
				else {
				replace `var' = . if partid == 74648201 | partid == 57729444 |partid == 74176305 |partid == 74232493 |partid == 74652235 |partid == 74643781 |partid == 74307048 |partid == 74304088 |partid == 74469795 |partid == 74315977 |partid == 74240721 |partid == 74226980 |partid == 74648201 | partid==74478203 
				}
			}
				
	
	* Amount too high 
	
		* We replace 3000 USD by 3000LD
			replace grantuse1amtunit_e =1 if partid ==74469844
		
		* He bought a motorbike for 850 USD, and nothing else, so we replace by 200
			replace grantuse1amt_e = 200 if partid == 74295878
 	
* Convert to USD

	forvalues i =1/3 {
		gen grantuse`i'amtusd_e = grantuse`i'amt_e if grantuse`i'amtunit_e==2
		replace grantuse`i'amtusd_e = grantuse`i'amt_e/70 if grantuse`i'amtunit_e==1
		move  grantuse`i'amtusd_e grantuse`i'amt_e
	}	
	
	foreach var in grantpaidrentamt grantunusedamt  {
		gen `var'usd_e = `var'_e if `var'unit_e==2
		replace `var'usd_e = `var'_e/70 if `var'unit_e==1
		move `var'usd_e `var'_e
	}	
	
 
* We convert the information from phase 1 into phase 2 variables. 

	* Dummy for whether they fill out the grant section in phase 1. We want to keep obs missing for people who didn't received the cash. 
		gen cashsectiondum = (grantuse1_e!=.)
			la var cashsectiondum "Answered the grant section in phase 1"

		foreach x in grantunspent_e grantconsumed_e granteduhealth_e grantinvest_e grantdagambsex_e grantgaveaway_e grantbizexp_e grantpdrent_e grantassets_e grantsvgsordebtpd_e grantluxuries_e grantother_e { 
			replace `x'= 0 if p1_e3wks ==1 & cashsectiondum==1
		}	

	* Not Spend : grantunspent_e "GrantStones: Not Spent (USD):"
		* In phase 1, we ask " How much of the money do you still have now that you haven't use"
 
			replace grantunspent_e = grantunusedamtusd if p1_e3wks ==1 & cashsectiondum==1
			replace grantunspent_e = 0 if grantunspent_e ==. & p1_e3wks ==1 & cashsectiondum==1
	
	* Savings :  grantsvgsordebtpd_e	"GrantStones: Savings or Debt Paid (USD):"
		* In phase 1, we ask "Thinking about first, second and third things, what did you do with the money 1- Put in keeping, 2- Bought something, 3-Other
		* Anytime they say 1, we add it the savings category from phase 2.

			forvalues i =1/3 {
				replace grantsvgsordebtpd_e = grantsvgsordebtpd_e + grantuse`i'amtusd_e if grantuse`i'_e==1 & p1_e3wks ==1 & cashsectiondum==1
			}
		
		* This guy said other but when he explained he said that he kept it. So savings.
			replace grantsvgsordebtpd_e = grantsvgsordebtpd_e + grantuse3amtusd_e if grantuse3_e==3 & grantuse3othspecify_e =="Keep it myself" & p1_e3wks ==1 & cashsectiondum==1
		
	* Business Investment :  grantinvest_e "GrantStones: Investments for business or for self (USD):"		
		* Bought "Umbrella, polish and nocket"  for his "Business" and "Use to work with"
			replace grantinvest_e = grantinvest_e + grantuse1amtusd_e if grantuse1_e==2 & grantuse1boughtwhy_e ==2 & (grantuse1boughtforbiz_e == "Use to work with") & p1_e3wks ==1  & cashsectiondum==1
		
		*  Bought a "Wheelbarrow" for his "Business"  "To sell my goods"
			replace grantinvest_e = grantinvest_e + grantuse1amtusd_e if grantuse1_e==2 & grantuse1boughtwhy_e ==2 & (grantuse1boughtforbiz_e == "To sell my goods") & p1_e3wks ==1 & cashsectiondum==1
		
		* Bought a motobike  
			replace grantinvest_e = grantinvest_e + grantuse1amtusd_e if grantuse1_e==2 & grantuse1boughtwhy_e ==1  & grantuse1boughtspecify_e == "Motobike"
				
	* Business related expenses : grantbizexp_e "GrantStones: Business Related Expenses (USD):"		
		
		* Bought "Dry goods" "Medicines" "Tarpaulin bay"  "Auction goods [slippers and clothes]" to "Sell it"
			replace grantbizexp_e = grantbizexp_e + grantuse1amtusd_e if grantuse1_e==2 & grantuse1boughtwhy_e ==2 & (grantuse1boughtforbiz_e =="Sell it" )  & p1_e3wks ==1 & cashsectiondum==1
			
		* Bought  "Dry goods" for "Business" to "Buying, selling"
			replace grantbizexp_e = grantbizexp_e + grantuse1amtusd_e if grantuse1_e==2 & grantuse1boughtwhy_e ==2 & (grantuse1boughtforbiz_e =="Buying, selling" )  & p1_e3wks ==1 & cashsectiondum==1
			
		* Bought "Goods" and "Goods[tiepoline]" to "Sell and buy"
			replace grantbizexp_e = grantbizexp_e + grantuse1amtusd_e if grantuse1_e==2 & grantuse1boughtwhy_e ==2 & (grantuse1boughtforbiz_e == "Sell and buy")  & p1_e3wks ==1 & cashsectiondum==1
			
		* Bought "Tapaulin" "Liquor and bottles" "Bought DK" "Cigarettes,matches, candles,omo soap, bath soap, watching soap." to "sell"
			replace grantbizexp_e = grantbizexp_e + grantuse1amtusd_e if grantuse1_e==2 & grantuse1boughtwhy_e ==2 & (grantuse1boughtforbiz_e == "Sell")  & p1_e3wks ==1 & cashsectiondum==1
			
		* Bought "Dry goods" Business	"To resell"
			replace grantbizexp_e = grantbizexp_e + grantuse1amtusd_e if grantuse1_e==2 & grantuse1boughtwhy_e ==2 & (grantuse1boughtforbiz_e =="To resell")  & p1_e3wks ==1 & cashsectiondum==1
		
		* Bought stuffs to resell 
			replace grantbizexp_e = grantbizexp_e + grantuse2amtusd_e if grantuse2_e==2 & grantuse2boughtwhy_e ==2 & p1_e3wks ==1 & cashsectiondum==1
		
			replace grantbizexp_e = grantbizexp_e + grantuse1amtusd_e if (grantuse1_e==3 & grantuse1othspecify_e =="Put in business") & p1_e3wks ==1 & cashsectiondum==1
			
			replace grantbizexp_e = grantbizexp_e + grantuse1amtusd_e if (grantuse1_e==3 & grantuse1othspecify_e == "Start my business") & p1_e3wks ==1 & cashsectiondum==1
			
			replace grantbizexp_e = grantbizexp_e + grantuse3amtusd_e if (grantuse3_e==3 & grantuse3othspecify_e =="Put in business") & p1_e3wks ==1 & cashsectiondum==1
			
			replace grantbizexp_e = grantbizexp_e + grantuse2amtusd_e if (grantuse2_e==3 & grantuse2othspecify_e=="Dk clothes to sell") & p1_e3wks ==1 & cashsectiondum==1
				
	* Gifts, Transfers : grantgaveaway_e	"GrantStones: Gifts, Transfers, etc. (USD):"
	
		replace grantgaveaway_e = grantgaveaway_e + grantuse2amtusd_e if grantuse2boughtspecify_e == "Gave it to his wife to do business." & p1_e3wks ==1 & cashsectiondum==1
		replace grantgaveaway_e = grantgaveaway_e + grantuse1amtusd_e if (grantuse1_e==3 & grantuse1othspecify_e=="give to woman to do business" ) & p1_e3wks ==1 & cashsectiondum==1
		replace grantgaveaway_e = grantgaveaway_e + grantuse2amtusd_e if (grantuse2_e==3 & grantuse2othspecify_e=="Give to chid mother" | grantuse2othspecify_e=="Give to son") & p1_e3wks ==1 & cashsectiondum==1
		replace grantgaveaway_e = grantgaveaway_e + grantuse3amtusd_e if (grantuse3_e==3 & (grantuse3othspecify_e =="Gave 10USD to my friends who didn't win that we went into agreement." | grantuse3othspecify_e == "child suport" |grantuse3othspecify_e == "Give it to my sister")) & p1_e3wks ==1 & cashsectiondum==1
		replace grantgaveaway_e = grantgaveaway_e + grantuse1amtusd_e if (grantuse1_e==3 & grantuse1othspecify_e=="Girl friend") & p1_e3wks ==1 & cashsectiondum==1
		replace grantgaveaway_e = grantgaveaway_e + grantuse2amtusd_e if (grantuse2_e==3 & grantuse2othspecify_e=="Give/share to/with friends" ) & p1_e3wks ==1 & cashsectiondum==1
		replace grantgaveaway_e = grantgaveaway_e + grantuse3amtusd_e if (grantuse3_e==3 & (grantuse3othspecify_e=="Share with friends" | grantuse3othspecify == "Friends")) & p1_e3wks ==1 & cashsectiondum==1

	* Household Assets : grantassets_e	"GrantStones: Large Household Assets (USD):"
	
		replace grantassets_e =grantassets_e + grantuse2amtusd_e if (grantuse2_e==3 & grantuse2othspecify_e =="Building house") & p1_e3wks ==1 & cashsectiondum==1

	* Drugs grantdagambsex_e	"GrantStones: Drugs, Alcohol, Gambling & Sex (USD):"
	
		replace grantdagambsex_e = grantdagambsex_e + grantuse1amtusd_e if (grantuse1_e==3 & grantuse1othspecify_e =="Bought goods [drugs-italian white], to sell.") & p1_e3wks ==1 & cashsectiondum==1

	* Health and Education granteduhealth_e	"GrantStones: Education and Health for self (USD):"
		* In phase 1, we cannot specify that the education if self, some specify it but not all
		
		replace granteduhealth_e = granteduhealth_e+ grantuse1amtusd_e if (grantuse1_e==3 & (grantuse1othspecify_e =="Paid school fees" | grantuse1othspecify_e =="Pay children school fees" | grantuse1othspecify_e =="Pay school fees" ) )  & p1_e3wks ==1 & cashsectiondum==1
		replace granteduhealth_e = granteduhealth_e + grantuse2amtusd_e if (grantuse2_e==3 & (grantuse2othspecify_e=="Paid school fees" | grantuse2othspecify_e=="Pay daughter school fees" | grantuse2othspecify_e=="School fees")) & p1_e3wks ==1 & cashsectiondum==1
		replace granteduhealth_e = granteduhealth_e + grantuse3amtusd_e if (grantuse3_e==2 & grantuse3boughtwhy_e==3 & grantuse3boughtspecify_e=="Clothes and school fees for daughter") & p1_e3wks ==1 & cashsectiondum==1
		
	* Consumption : grantconsumed_e	"GrantStones: Consumption (USD): 
		* In phase 1. "Matress" "Clothes and footwear" "Wearing" "Shoe" "Clothes" "Sneakers" "Clother" "Shoes, clothe s and floor mat"  "Bought mattress, baby tub, and pay rent." "Matress and floor mat"
			* "Pay rent and bought food" "Rice" "Cloths" "Food" "Rice" "Clothes"  "Phone" "Bottles" "Self use" "Self use"  "Materials"
			
			forvalues i =1/3 {
				replace grantconsumed_e = grantconsumed_e + grantuse`i'amtusd_e if grantuse`i'_e==2 & grantuse`i'boughtwhy_e ==1 & grantuse1boughtspecify_e != "Motobike"  
			}
			
		replace grantconsumed_e = grantconsumed_e + grantuse2amtusd_e if (grantuse2_e==3 & grantuse2othspecify_e=="To fixed room" | grantuse2othspecify_e=="Transportation" )
		replace grantconsumed_e = grantconsumed_e + grantuse3amtusd_e if (grantuse3_e==3 & grantuse3othspecify_e=="Use the rest")
	
	* Rent : grantpdrent_e "GrantStones: Paying Rent (USD):"
	 
		replace grantpdrent_e = grantpdrent_e + grantpaidrentamtusd_e if p1_e3wks ==1 & cashsectiondum==1
		replace grantpdrent_e = 0 if grantpdrent_e == . & p1_e3wks ==1 & cashsectiondum==1
		replace grantpdrent_e = grantpdrent_e + grantuse1amtusd_e if grantuse1_e ==3 & grantuse1othspecify_e =="Paid rent" & p1_e3wks ==1 & cashsectiondum==1
		replace grantpdrent_e = grantpdrent_e + grantuse1amtusd_e if grantuse1_e ==3 & grantuse1othspecify_e =="Rent-room" & p1_e3wks ==1 & cashsectiondum==1
			 			
	
	* Total spent 
		egen granttot_e = rowtotal(grantunspent_e grantconsumed_e granteduhealth_e grantinvest_e grantdagambsex_e grantgaveaway_e grantbizexp_e grantpdrent_e grantassets_e grantsvgsordebtpd_e grantluxuries_e grantother_e)
	
		* 2 people, said that they didn't use 200 and that they saved 200. They are obviously double counting.
		replace  grantunspent_e = 0 if  grantsvgsordebtpd_e ==200 & granttot_e ==400
		
		* 1 people, said that they didn't use 120 and that they saved 120. They are obviously double counting.
		replace  grantunspent_e = 0 if  grantsvgsordebtpd_e ==120 & granttot_e ==320

		* 1 people, said that they didn't use 95 and that they saved 95. They are obviously double counting.
		replace  grantunspent_e = 0 if  grantsvgsordebtpd_e ==95 & granttot_e ==280
	
		* 1 people, said that they didn't use 95 and that they saved 95. They are obviously double counting.
		replace  grantunspent_e = 0 if  grantsvgsordebtpd_e ==90 & granttot_e ==245
		
		gen excess=granttot_e-200 if granttot_e>200 & granttot_e!=.
		replace grantunspent_e=grantunspent_e-excess if excess>0 & excess!=. & granttot_e!=. & grantunspent_e>0 & grantunspent_e!=. & grantunspent_e>excess
		drop excess

		drop granttot_e 
		egen granttot_e = rowtotal(grantunspent_e grantconsumed_e granteduhealth_e grantinvest_e grantdagambsex_e grantgaveaway_e grantbizexp_e grantpdrent_e grantassets_e grantsvgsordebtpd_e grantluxuries_e grantother_e)
		gen excess=granttot_e-200 if granttot_e>200 & granttot_e!=.
		replace grantunspent_e=0 if excess>=grantunspent_e & grantunspent_e!=. & granttot_e>200 & granttot_e!=.
		drop excess
		
		drop granttot_e 
		egen granttot_e = rowtotal(grantunspent_e grantconsumed_e granteduhealth_e grantinvest_e grantdagambsex_e grantgaveaway_e grantbizexp_e grantpdrent_e grantassets_e grantsvgsordebtpd_e grantluxuries_e grantother_e)
		gen excess=granttot_e-200 if granttot_e>200 & granttot_e!=.
		replace grantsvgsordebtpd_e=grantsvgsordebtpd_e-excess if granttot_e>200 & granttot_e!=. & grantsvgsordebtpd_e>0 & grantsvgsordebtpd_e!=. & grantsvgsordebtpd_e>=excess
		drop excess	
		
		drop granttot_e 
		egen granttot_e = rowtotal(grantunspent_e grantconsumed_e granteduhealth_e grantinvest_e grantdagambsex_e grantgaveaway_e grantbizexp_e grantpdrent_e grantassets_e grantsvgsordebtpd_e grantluxuries_e grantother_e)
		replace grantsvgsordebtpd_e=0 if granttot_e>=200 & p3_e5w==1
		gen missing=200-granttot_e if granttot_e<200 & granttot_e!=. & granttot_e>0
		replace grantsvgsordebtpd_e=missing if granttot_e<200 & granttot_e!=. & granttot_e>0 & p3_e5w==1
		drop missing
		
		drop granttot_e 
		egen granttot_e = rowtotal(grantunspent_e grantconsumed_e granteduhealth_e grantinvest_e grantdagambsex_e grantgaveaway_e grantbizexp_e grantpdrent_e grantassets_e grantsvgsordebtpd_e grantluxuries_e grantother_e)
		gen missing=200-granttot_e if granttot_e<200 & granttot_e!=. & granttot_e>0
		replace grantunspent_e=grantunspent_e+missing if granttot_e<200 & granttot_e!=. & granttot_e>0
		drop missing
		
		drop granttot_e 
		egen granttot_e = rowtotal(grantunspent_e grantconsumed_e granteduhealth_e grantinvest_e grantdagambsex_e grantgaveaway_e grantbizexp_e grantpdrent_e grantassets_e grantsvgsordebtpd_e grantluxuries_e grantother_e)
			la var granttot_e "GrantStones: Total"
			

* In phase 2, some misplaced amount in categorie "Other" 
 
	* Not spent
		replace grantunspent_e = grantother_e if grantotherspecify_e=="Keeping in my bag at home"
		replace grantother_e = 0 if grantotherspecify_e=="Keeping in my bag at home"
		replace grantotherspecify_e = "" if grantotherspecify_e=="Keeping in my bag at home"
		
	* Consumption (Food and wearings)
		replace grantconsumed_e = grantother_e if grantotherspecify_e=="Food for the house" | grantotherspecify_e=="Under clothes" | grantotherspecify_e=="Wearings for parents" | grantotherspecify_e=="Feet wear" | grantotherspecify_e=="Trans/lunch"
		replace grantother_e = 0 if grantotherspecify_e=="Food for the house"| grantotherspecify_e=="Under clothes" | grantotherspecify_e=="Wearings for parents" | grantotherspecify_e=="Feet wear" | grantotherspecify_e=="Trans/lunch"
		replace grantotherspecify_e = "" if grantotherspecify_e=="Food for the house"| grantotherspecify_e=="Under clothes" | grantotherspecify_e=="Wearings for parents" | grantotherspecify_e=="Feet wear" | grantotherspecify_e=="Trans/lunch"
 
	* Transferts
		replace grantgaveaway_e = grantother_e if  grantotherspecify_e=="Unlucky friend" | grantotherspecify_e=="Unlucky friends" | grantotherspecify_e=="Friends didn't win " | grantotherspecify_e=="FRIENDS" | 	grantotherspecify_e=="The man who recommend them for the program"
		replace grantother_e = 0 if  grantotherspecify_e=="Unlucky friend" | grantotherspecify_e=="Unlucky friends" | grantotherspecify_e=="Friends didn't win " | grantotherspecify_e=="FRIENDS" | 	grantotherspecify_e=="The man who recommend them for the program"
		replace grantotherspecify_e = "" if  grantotherspecify_e=="Unlucky friend" | grantotherspecify_e=="Unlucky friends" | grantotherspecify_e=="Friends didn't win " | grantotherspecify_e=="FRIENDS" | 	grantotherspecify_e=="The man who recommend them for the program"
	
	* Large household assets
		replace grantassets_e = grantother_e if grantotherspecify_e=="Bought zinc for my grand mother house" | grantotherspecify_e=="I bought blocks to fix my room" |	grantotherspecify_e=="One bag of cement to renovate my room" | grantotherspecify_e=="Plastic" |grantotherspecify_e=="Buy zinc,nail,stick for fixing and repairing business center and house." 	|grantotherspecify_e=="Spend the entire 200 USD on renovating my house" 	|grantotherspecify_e=="Zinc, matresses, flood mat," 	
		replace grantother_e = 0 if grantotherspecify_e=="Bought zinc for my grand mother house" | grantotherspecify_e=="I bought blocks to fix my room" |	grantotherspecify_e=="One bag of cement to renovate my room" | grantotherspecify_e=="Plastic" |grantotherspecify_e=="Buy zinc,nail,stick for fixing and repairing business center and house." 	|grantotherspecify_e=="Spend the entire 200 USD on renovating my house" 	|grantotherspecify_e=="Zinc, matresses, flood mat," 	
		replace grantotherspecify_e = "" if grantotherspecify_e=="Bought zinc for my grand mother house" | grantotherspecify_e=="I bought blocks to fix my room" |	grantotherspecify_e=="One bag of cement to renovate my room" | grantotherspecify_e=="Plastic" |grantotherspecify_e=="Buy zinc,nail,stick for fixing and repairing business center and house." 	|grantotherspecify_e=="Spend the entire 200 USD on renovating my house" 	|grantotherspecify_e=="Zinc, matresses, flood mat," 	
		
		replace grantassets_e = grantother_e if grantotherspecify_e=="Bought a bundle of zinc for   building." 	|grantotherspecify_e=="Dig well for water for my car washing area,buy blocks and cement for my house." 	|grantotherspecify_e=="Fix his bedroom." 	|grantotherspecify_e=="Pay or buy for stick and Zinc for my room roof." 	|grantotherspecify_e=="Zinc" 	|grantotherspecify_e=="Renovation on huose." 	|grantotherspecify_e=="Buy celing tile,cement,zinc for house renovation." 
		replace grantother_e = 0 if grantotherspecify_e=="Bought a bundle of zinc for   building." 	|grantotherspecify_e=="Dig well for water for my car washing area,buy blocks and cement for my house." 	|grantotherspecify_e=="Fix his bedroom." 	|grantotherspecify_e=="Pay or buy for stick and Zinc for my room roof." 	|grantotherspecify_e=="Zinc" 	|grantotherspecify_e=="Renovation on huose." 	|grantotherspecify_e=="Buy celing tile,cement,zinc for house renovation." 
		replace grantotherspecify_e = "" if grantotherspecify_e=="Bought a bundle of zinc for   building." 	|grantotherspecify_e=="Dig well for water for my car washing area,buy blocks and cement for my house." 	|grantotherspecify_e=="Fix his bedroom." 	|grantotherspecify_e=="Pay or buy for stick and Zinc for my room roof." 	|grantotherspecify_e=="Zinc" 	|grantotherspecify_e=="Renovation on huose." 	|grantotherspecify_e=="Buy celing tile,cement,zinc for house renovation." 
		
 
* Aggregated Categories version 1

	egen grantsavingsnotspend_e = rowtotal (grantunspent_e  grantsvgsordebtpd_e)
		replace grantsavingsnotspend_e = . if grantunspent_e==. &  grantsvgsordebtpd_e==.
		la var grantsavingsnotspend_e "Grant: Savings or Not spent"
		
	egen grantinvestment_e = rowtotal (granteduhealth_e grantinvest_e  grantbizexp_e grantpdrent_e grantassets_e)
		replace grantinvestment_e = . if granteduhealth_e ==. &  grantinvest_e==. &    grantbizexp_e==. &   grantpdrent_e==. &   grantassets_e==. 
		la var grantinvestment_e "Grant: Future Oriented Investment"
		
	egen granttemptation_e= rowtotal (grantdagambsex_e  grantluxuries_e)
		replace granttemptation_e = . if grantdagambsex_e  ==. & grantluxuries_e==. 
		la var granttemptation_e "Grant: Temtptation and Luxury Consumption"
		
	egen grantothertransfert_e = rowtotal (grantgaveaway_e  grantother_e)
		replace grantothertransfert_e = . if grantgaveaway_e  ==. & grantother_e==. 
		la var grantothertransfert_e "Grant: Other (Transportation and transferts, gifts)"
		
   sum grantsavingsnotspend_e grantconsumed_e  grantinvestment_e granttemptation_e grantothertransfert_e
 
* Aggregated Categories version 2
	egen grantneutral_e = rowtotal (grantgaveaway_e grantunspent_e grantother_e grantconsumed_e grantbizexp_e)
		replace grantneutral_e = . if  grantunspent_e==. &   grantother_e==.  & grantconsumed_e==. & grantbizexp_e==. & grantgaveaway_e  ==.
		la var grantneutral_e "Grant: Neutral Spending"
	
	egen granttempt_e = rowtotal ( grantdagambsex_e  grantluxuries_e  )
		replace granttempt_e = . if grantdagambsex_e ==. &  grantluxuries_e ==. 
		la var granttempt_e "Grant: Temptation Spending"
	
	egen grantfuture_e = rowtotal ( grantsvgsordebtpd_e granteduhealth_e grantinvest_e grantpdrent_e grantassets_e)
		replace grantfuture_e = . if  grantsvgsordebtpd_e==. &  granteduhealth_e ==. & grantinvest_e  ==.  & grantpdrent_e  ==. &grantassets_e ==. 
		la var grantfuture_e "Grant: Future Spending"
	   
* Compute proportion of total 

	foreach x in grantneutral granttempt grantfuture grantsavingsnotspend grantinvestment granttemptation grantothertransfert grantunspent grantconsumed granteduhealth grantinvest grantdagambsex grantgaveaway grantbizexp grantpdrent grantassets grantsvgsordebtpd grantluxuries grantother { 
		local lbl : variable label `x'_e
		gen `x'prop_e = `x'_e/200  
			la var `x'prop_e "`lbl' Prop"
	}	
	

// EMPLOYMENT VARIABLES

foreach p in b e {

	foreach x in contract shop table buysell pettytrade trade office carload carwash moto carryload guard houseclswp scavenge beg farm drugsell stealing gambling smallbiz constr fish goldrubber other {

	
				gen `x'4whrs_zero_`p'=`x'4whrstot_`p'
				replace `x'4whrs_zero_`p'=0 if `x'4whrs_zero_`p'==.
			
			
				gen `x'7da_zero_`p'=`x'4whrs_zero_`p'/4 
				
				replace `x'7da_zero_`p'=80 if `x'7da_zero_`p'>80
				
				la var `x'7da_zero_`p' "`x': Average weekly hours"
				
				}
			
			}
			
			
	foreach p in b e {

			egen total7da_zero_`p' = rowtotal(contract7da_zero_`p' shop7da_zero_`p' table7da_zero_`p' buysell7da_zero_`p' pettytrade7da_zero_`p' trade7da_zero_`p' office7da_zero_`p' carload7da_zero_`p' carwash7da_zero_`p' moto7da_zero_`p' carryload7da_zero_`p' guard7da_zero_`p' houseclswp7da_zero_`p' scavenge7da_zero_`p' beg7da_zero_`p' farm7da_zero_`p' drugsell7da_zero_`p' stealing7da_zero_`p' gambling7da_zero_`p' smallbiz7da_zero_`p' constr7da_zero_`p' fish7da_zero_`p' goldrubber7da_zero_`p' other7da_zero_`p'), m
				la var total7da_zero_`p' "Average weekly work hours"			
			
			egen illicit7da_zero_`p' = rowtotal(drugsell7da_zero_`p'	stealing7da_zero_`p'	gambling7da_zero_`p'	goldrubber7da_zero_`p'	scavenge7da_zero_`p'	beg7da_zero_`p'), m
				la var illicit7da_zero_`p' "Average weekly illicit work hours"
				
			egen agricul7da_zero_`p' = rowtotal(farm7da_zero_`p' fish7da_zero_`p'), m
				la var agricul7da_zero_`p' "Average weekly agricultural work hours"
				
			egen nonagwage7da_zero_`p' = rowtotal(contract7da_zero_`p' carload7da_zero_`p' carwash7da_zero_`p'	moto7da_zero_`p'	carryload7da_zero_`p'	constr7da_zero_`p'	guard7da_zero_`p'	houseclswp7da_zero_`p'	other7da_zero_`p'), m
				la var nonagwage7da_zero_`p' "Average weekly hours, non-agricultural low-skill wage labor"
			
			egen nonagbiz7da_zero_`p' = rowtotal(shop7da_zero_`p'	table7da_zero_`p'	buysell7da_zero_`p'	pettytrade7da_zero_`p'	smallbiz7da_zero_`p'), m
				la var nonagbiz7da_zero_`p' "Average weekly hours, non-agricultural low-skill business"

			egen nonaghigh7da_zero_`p' = rowtotal(trade7da_zero_`p'	office7da_zero_`p'), m
				la var nonaghigh7da_zero_`p' "Average weekly hours, non-agricultural high-skill work"
			
			egen allbiz7da_zero_`p' = rowtotal(nonagbiz7da_zero_`p' agricul7da_zero_`p'), m
				la var allbiz7da_zero_`p' "All weekly hours, business for self"
			
			}
			
	// Work Experience By Category
	egen agriculeveramt_b = rowtotal(farmeveramt_b)
		la var agriculeveramt_b "Years of experience in agricultural"
	egen nonagbizeveramt_b = rowtotal(shopeveramt_b tableeveramt_b buyselleveramt_b pettytradeeveramt_b)
		la var nonagbizeveramt_b "Years of experience in non-agricultural low-skill business"
	egen nonaghigheveramt_b = rowtotal(tradeeveramt_b	officeeveramt_b)
		la var nonaghigheveramt_b "Years of experience in non-agricultural high-skill work"
	egen allbizeveramt_b = rowtotal(nonagbizeveramt_b agriculeveramt_b)
		la var allbizeveramt_b "Years of experience in business for self"

		
	// COMPOSITE ECONOMIC VARIABLES //
	foreach var of varlist   profitsump99avg7d_e    cstot2wusd_e     {
					qui sum `var'
					qui gen Norm_`var'= (`var'-r(mean))/r(sd)
				}
				egen success_e=rowmean(Norm_profitsump99avg7d_e Norm_cstot2wusd_e wealth_indexstd_e) if (p2_e2w2w==1 | p3_e5w==1 | p1_e12m==1 | p2_e12m==1 | p3_e12m==1)
				sum success_e 
				replace success_e = (success_e-r(mean))/r(sd)
				sum Norm_* success_e
				drop Norm_*
				la var success_e "Index of Economic Success"
				
	foreach var of varlist   profitsump99avg7d_b      {
					qui sum `var'
					qui gen Norm_`var'= (`var'-r(mean))/r(sd)
				}
				egen success_b=rowmean(Norm_profitsump99avg7d_b wealth_indexstd_b)
				sum success_b if round == 1
				replace success_b = (success_b-r(mean))/r(sd)
				sum Norm_* success_b
				drop Norm_*
				la var success_b "Index of Economic Success (does not have consumption, as in endline)"
				 
	// COMPOSITE "BAD BEHAVIOR" INDEX
	foreach p in b e {
		foreach v in asbhostil disputes_all_z carryweapon drugssellever 	///
		stealnb arrested domabuse_z { 
			cap sum `v'_`p'
			cap gen BB_`v'_std = (`v'_`p' - r(mean))/r(sd)
		}
	egen badbehavior_index_`p' = rowtotal( BB_*), m
	qui sum badbehavior_index_`p'
	qui replace badbehavior_index_`p' = (badbehavior_index_`p' - r(mean))/r(sd) 
	la var badbehavior_index_`p' "Standardized Average of Standardized Bad Behaviors"
		drop BB_*
	}
	
	
	* Create version that uses only high/low emphasis components
	
	foreach x in g1 g15 g2 {
			foreach v in asb_`x' hostility_`x' disputes_`x' carryweapon drugssellever 	///
				stealnb_`x' arrested_`x' { 
					cap sum `v'_e
					cap gen BB_`v'_std = (`v'_e - r(mean))/r(sd)
			}
			egen badbehavior_index`x'_e = rowmean ( BB_*)
			sum badbehavior_index`x'_e
				qui replace badbehavior_index`x'_e = (badbehavior_index`x'_e - r(mean))/r(sd)
			la var badbehavior_index`x'_e "Standardized Average of Standardized Bad Behaviors, (emphasis `x')"
				drop BB_*
	}
				
	foreach x in le1 le15 le2 {				
			foreach v in asb_`x' hostility_`x' disputes_all_`x' 	///
				stealnb_`x' arrested_`x' { 
					cap sum `v'_e
					cap gen BB_`v'_std = (`v'_e - r(mean))/r(sd)
			}
			egen badbehavior_index`x'_e = rowmean ( BB_*)
			sum badbehavior_index`x'_e
				qui replace badbehavior_index`x'_e = (badbehavior_index`x'_e - r(mean))/r(sd)
			la var badbehavior_index`x'_e "Standardized Average of Standardized Bad Behaviors, (emphasis `x')"
				drop BB_*
	}
	
	
	/* Prosocial Behavior Index */
	foreach x in groups groupleadindex publicgoodcontrnumb trustindex {
		sum `x'_e
		gen Z_`x' = (`x'_e-r(mean))/r(sd)
		}
	egen prosocialindex_e = rowmean(Z_*)
		sum prosocialindex_e
		replace prosocialindex_e = (prosocialindex_e-r(mean))/r(sd) 
		la var prosocialindex_e "Prosocial behavior index, Z-score"
	
	
	/*  Well-being Index */
	foreach x in laddernow subwellbeing relwellbeing {
		sum `x'_e
		gen Z_`x' = (`x'_e-r(mean))/r(sd)
		}
	egen wellbeing_e = rowmean(Z_*)
		sum wellbeing_e
		replace wellbeing_e = (wellbeing_e-r(mean))/r(sd) 
		la var wellbeing_e "Well-being index, Z-score"
	
			/* Construct risk */
		*********************
			/* Baseline */
			/* Impute and standardize components */
			foreach x in time_decl_spendquick th_avdmnywstingfrnds_resc th_avdthvngfrnds_resc time_decl_celebrate time_decl_saveproblems_resc time_decl_patienceladder time_decl_patient_resc {
				qui sum `x'_b if round == 1, d
				qui gen `x'm_b = cond(!missing(`x'_b),`x'_b,r(p50))
				qui sum `x'm_b if round == 1
				qui gen `x'z_b = (`x'm_b - r(mean))/r(sd)
				la var `x'z_b "`: var la `x'_b' (standardized, imputed)"		
			}
			qui egen timedecl_b = rowtotal (time_decl_spendquickz_b th_avdmnywstingfrnds_rescz_b th_avdthvngfrnds_rescz_b time_decl_celebratez_b time_decl_saveproblems_rescz_b time_decl_patienceladderz_b time_decl_patient_rescz_b), m
			qui sum timedecl_b if round == 1
			qui replace timedecl_b = (timedecl_b-r(mean))/r(sd) 
				la var timedecl_b "Declared patience (higher = more patient)"		
				
			
			/* Endline */
			foreach x in time_decl_spendquick th_avdmnywstingfrnds_resc th_avdthvngfrnds_resc time_decl_celebrate time_decl_saveproblems_resc time_decl_patienceladder time_decl_patient_resc {
				qui sum `x'_e if round == 1, d
				qui gen `x'm_e = cond(!missing(`x'_e),`x'_e,r(p50))
				qui sum `x'm_e if round == 1
				qui gen `x'z_e = (`x'm_e - r(mean))/r(sd)
				la var `x'z_e "`: var la `x'_e' (standardized, imputed)"		
			}
			qui egen timedecl_e = rowtotal (time_decl_spendquickz_e th_avdmnywstingfrnds_rescz_e th_avdthvngfrnds_rescz_e time_decl_celebratez_e time_decl_saveproblems_rescz_e time_decl_patienceladderz_e time_decl_patient_rescz_e), m
			qui sum timedecl_e if round == 1
			qui replace timedecl_e = (timedecl_e-r(mean))/r(sd) 
				la var timedecl_e "Declared patience (higher = more patient)"		
				
			/* Individual components */	
			qui egen timedecl_p_e = rowtotal (time_decl_saveproblems_rescz_e time_decl_patienceladderz_e time_decl_patient_rescz_e), m
			qui sum timedecl_p_e if round == 1
			qui replace timedecl_p_e = (timedecl_p_e-r(mean))/r(sd) 
				la var timedecl_p_e "Declared patience (higher = more patient)"		
			
			qui egen timedecl_t_e = rowtotal (time_decl_spendquickz_e th_avdmnywstingfrnds_rescz_e time_decl_celebratez_e),m
			qui sum timedecl_t_e if round == 1
			qui replace timedecl_t_e = (timedecl_t_e-r(mean))/r(sd) 
				la var timedecl_t_e "Declared time inconsistency (higher = more time consistent)"
			
			
		/* Construct time preference */
		********************
			foreach x in riskladder keepjob gamble_resc  plentyprofit_resc dangerfun motorcyclenight {
				qui sum risk_decl_`x'_b if round == 1, d
				qui gen rd_`x'med_b = cond(!missing(risk_decl_`x'_b),risk_decl_`x'_b,r(p50))
				qui sum rd_`x'med_b if round == 1
				qui gen rd_`x'_std_b = (rd_`x'med_b - r(mean))/r(sd)
				la var rd_`x'_std_b "`: var la risk_decl_`x'_b' (standardized, imputed)"
			}
			qui egen riskdecl_b = rowtotal(rd_riskladder_std_b rd_keepjob_std_b rd_gamble_resc_std_b  rd_plentyprofit_resc_std_b rd_dangerfun_std_b rd_motorcyclenight_std_b), m
			qui sum riskdecl_b if round == 1
			qui replace riskdecl_b = (riskdecl_b-r(mean))/r(sd) 
			la var riskdecl_b "Declared risk appetite (higher = less risk aversion)"
		
		/* Overall Cognitive Index */
		*****************************
			* Baseline 
			* Z-scores
			foreach v in maze3backtrack maze3firsttouch 				///
			puzzletimesec A_1timesec A_2timesec A_3timesec A_1error 	///
			A_2error A_3error fordigscore backdigscore {
				qui sum `v'_b if round == 1, d
				qui gen `v'_med_b = cond(!missing(`v'_b),`v'_b ,r(p50))
				qui sum `v'_med_b if round == 1
				gen `v'_std_b = (`v'_med_b-r(mean))/r(sd)
				la var `v'_std_b "`v'_b Z-Score"
			}
			/* Rescale "bad" measures */
			foreach v in A_1timesec A_2timesec A_3timesec A_1error A_2error A_3error puzzletimesec maze3backtrack {
				gen `v'_std_resc_b = -`v'_std_b
				la var `v'_std_resc_b "Resc: `:var la ``v'_std_b''"
			}
			// Overall Measure
			egen cognitive_score_all_b = rowmean(maze3backtrack_std_resc_b maze3firsttouch_std_b 	///
			puzzletimesec_std_resc_b A_1timesec_std_resc_b A_2timesec_std_resc_b 			///
			A_3timesec_std_resc_b A_1error_std_resc_b A_2error_std_resc_b A_3error_std_resc_b 	///
			fordigscore_std_b backdigscore_std_b)
				qui sum cognitive_score_all_b if round == 1
				qui replace cognitive_score_all_b = (cognitive_score_all_b - r(mean))/r(sd)
				la var cognitive_score_all_b "Standardized index of 11 cognitive function measures"
				
			// Cognitive Measure
			egen cognitive_score_b = rowmean(puzzletimesec_std_resc_b A_1timesec_std_resc_b 	///
			A_1error_std_resc_b fordigscore_std_b)
				qui sum cognitive_score_b if round == 1
				qui replace cognitive_score_b = (cognitive_score_b - r(mean))/r(sd)
				la var cognitive_score_b "Standardized index of 4 cognitive function measures"
			
		// Construct executive function measure
		*********************************
			foreach n in 2 3 {
				foreach A in timesec error {
					reg A_`n'`A'_std_b A_1`A'_std_b if round == 1
						predict A_`n'`A'_resid_b, resid
						qui sum A_`n'`A'_resid_b if round == 1,
						replace A_`n'`A'_resid_b = -(A_`n'`A'_resid_b - r(mean))/r(sd)
				}
			}
			reg backdigscore_std_b fordigscore_std_b if round == 1
				predict backdigscore_resid_b, resid
				qui sum backdigscore_resid_b if round == 1,
				replace backdigscore_resid_b = (backdigscore_resid_b - r(mean))/r(sd)
			egen ef_score_b = rowmean(A_2timesec_resid_b A_3timesec_resid_b A_2error_resid_b A_3error_resid_b maze3firsttouch_std_b maze3backtrack_std_resc_b backdigscore_resid_b)
				qui sum ef_score_b
				qui replace ef_score_b = (ef_score_b - r(mean))/r(sd)
				la var ef_score_b "Standardized index of executive function"
				
		// Cognitive abilities index, including literacy and numeracy
		foreach x in literacy_b mathscore_b cognitive_score_b ef_score_b {
			sum `x' if round == 1
			qui gen stdtemp_`x' = (`x' - r(mean))/r(sd)
		}
		egen cogabilities_z_b = rowtotal(stdtemp_*), m
		qui sum cogabilities_z_b if round == 1
		qui replace cogabilities_z_b = (cogabilities_z_b-r(mean))/r(sd)
		la var cogabilities_z_b "Index of literacy, numeracy, cognitive score, and executive function"
		drop stdtemp_*
		
		
		
		/* Overall Cognitive Index */
		*****************************
			* Baseline 
			* Z-scores
			foreach v in maze3backtrack maze3firsttouch 				///
			puzzletimesec A_1timesec A_2timesec A_3timesec A_1error 	///
			A_2error A_3error fordigscore backdigscore {
				qui sum `v'_e if round == 1, d
				qui gen `v'_med_e = cond(!missing(`v'_e),`v'_e ,r(p50))
				qui sum `v'_med_e if round == 1
				gen `v'_std_e = (`v'_med_e-r(mean))/r(sd)
				la var `v'_std_e "`v'_e Z-Score"
			}
			/* Rescale "bad" measures */
			foreach v in A_1timesec A_2timesec A_3timesec A_1error A_2error A_3error puzzletimesec maze3backtrack {
				gen `v'_std_resc_e = -`v'_std_e
				la var `v'_std_resc_e "Resc: `:var la ``v'_std_e''"
			}
			// Overall Measure
			egen cognitive_score_all_e = rowmean(maze3backtrack_std_resc_e maze3firsttouch_std_e 	///
			puzzletimesec_std_resc_e A_1timesec_std_resc_e A_2timesec_std_resc_e 			///
			A_3timesec_std_resc_e A_1error_std_resc_e A_2error_std_resc_e A_3error_std_resc_e 	///
			fordigscore_std_e backdigscore_std_e)
				qui sum cognitive_score_all_e if round == 1
				qui replace cognitive_score_all_e = (cognitive_score_all_e - r(mean))/r(sd)
				la var cognitive_score_all_e "Standardized index of 11 cognitive function measures"
				
			// Cognitive Measure
			egen cognitive_score_e = rowmean(puzzletimesec_std_resc_e A_1timesec_std_resc_e 	///
			A_1error_std_resc_e fordigscore_std_e)
				qui sum cognitive_score_e if round == 1
				qui replace cognitive_score_e = (cognitive_score_e - r(mean))/r(sd)
				la var cognitive_score_e "Standardized index of 4 cognitive function measures"
			
		// Construct executive function measure
		*********************************
			foreach n in 2 3 {
				foreach A in timesec error {
					reg A_`n'`A'_std_e A_1`A'_std_e if round == 1
						predict A_`n'`A'_resid_e, resid
						qui sum A_`n'`A'_resid_e if round == 1,
						replace A_`n'`A'_resid_e = -(A_`n'`A'_resid_e - r(mean))/r(sd)
				}
			}
			reg backdigscore_std_e fordigscore_std_e if round == 1
				predict backdigscore_resid_e, resid
				qui sum backdigscore_resid_e if round == 1,
				replace backdigscore_resid_e = (backdigscore_resid_e - r(mean))/r(sd)
			egen ef_score_e = rowmean(A_2timesec_resid_e A_3timesec_resid_e A_2error_resid_e A_3error_resid_e  backdigscore_resid_e) /* maze3firsttouch_std_e maze3backtrack_std_resc_e */
				qui sum ef_score_e
				qui replace ef_score_e = (ef_score_e - r(mean))/r(sd)
				la var ef_score_e "Standardized index of executive function"
			
			* Generate exeuctive function components *
			egen ef_arrowtime_e = rowmean(A_2timesec_resid_e A_3timesec_resid_e)
			egen ef_arrowerror_e = rowmean(A_2error_resid_e A_3error_resid_e)
			egen ef_maze_e = rowmean(maze3firsttouch_std_e maze3backtrack_std_resc_e)
			gen ef_backdig_e = backdigscore_resid_e
			
			foreach q in arrowtime arrowerror maze backdig {
				qui sum ef_`q'_e
				replace ef_`q'_e = (ef_`q'_e - r(mean))/r(sd) 
			}
					
		// Cognitive abilities index, including literacy and numeracy
		foreach x in literacy_e  cognitive_score_e ef_score_e {
			sum `x' if round == 1
			qui gen stdtemp_`x' = (`x' - r(mean))/r(sd)
		}
		egen cogabilities_z_e = rowtotal(stdtemp_*), m
		qui sum cogabilities_z_e if round == 1
		qui replace cogabilities_z_e = (cogabilities_z_e-r(mean))/r(sd)
		la var cogabilities_z_e "Index of literacy, numeracy, cognitive score, and executive function"
		drop stdtemp_*
		
			// b. STANDARDIZE COEFFICIENTS
 
			foreach x in grassever grassdailyuser  harddrugsever harddrugsdailyuser drugssellever steals_felony  steals peerquality asb hostility asbhostil houravg7d illicit7dhrsavg formal7dhrsavg informal7dhrsavg patient_game_real inconsistent_game_real profitsump99avg7d bizexptot bizstocktot cstot2wusd disputes_serious_all   risk_game_real stealnb savstock sleepstreet2wdys cshealthedu2wusd csfood3dusd csnonfood2wusd{ 
				local lbl : variable label `x'_e
				qui egen `x'std_e = std(`x'_e)
				qui replace `x'std_e=. if `x'_e==.
				qui la var `x'std_e "`lbl' (Z-Score)"
			}
			
			foreach x in grassever grassdailyuser  harddrugsever harddrugsdailyuser drugssellever steals_felony  steals peerquality asb hostility  patient_game_real stealnb risk_game_real  inconsistent_game_real cashsumprofit4wp99 { 
				local lbl : variable label `x'_b
				qui egen `x'std_b = std(`x'_b)
				qui replace `x'std_b=. if `x'_b==.
				qui la var `x'std_b "`lbl' (Z-Score)"
				
			}
			


foreach x in peerqualitystd famsupportindex patronlvl rel_commanders{
	qui sum `x'_e
	qui gen Z_`x' = (`x'_e - r(mean))/r(sd)
	}	
	
 	qui egen socialnetwork_e = rowtotal(Z_*), m
	drop Z_*
	qui sum socialnetwork_e
	qui replace socialnetwork_e = (socialnetwork_e-r(mean))/r(sd)
	la var socialnetwork_e "Standardized index of social network"
		

	// CREATE STRATA VARIABLE
	
	gen strata=.
	 
	replace strata=1 if redlight_p1==1
	replace strata=2 if redlight_p2==1
	replace strata=3 if centralmonrovia_p2==1
	replace strata=4 if redlight_p3==1
	replace strata=5 if centralmonrovia_p3==1
	replace strata=6 if claratown_p3==1
	replace strata=7 if logantown_p3==1
	replace strata=8 if newkrutown_p3==1
	
	// CREATE SHORT-TERM DUMMY
	
	replace p1_e3wks=1 if phase==1 & round==1
	replace p1_e5m=1 if phase==1 & round==3
	replace p1_e7m=1 if phase==1 & round==4
	replace p1_e12m=1 if phase==1 & round==5
	replace p1_e13m=1 if phase==1 & round==6
	replace p2_e2wks=1 if phase==2 & round==1
	replace p2_e2w2w=1 if phase==2 & round==2
	replace p2_e12m=1 if phase==2 & round==5
	replace p2_e13m=1 if phase==2 & round==6
	replace p3_e2w=1 if phase==0 & round==1
	replace p3_e5w=1 if phase==0 & round==2
	replace p3_e12m=1 if phase==0 & round==5
	replace p3_e13m=1 if phase==0 & round==6
	
	gen MTEL = 0
	replace MTEL=1 if p1==1 & round==3 
	replace MTEL=1 if p1==1 & round==4
		la var MTEL "Middle Endline (exclude)"
	
	gen STEL=(p1_e3wks==1|p2_e2wks==1|p2_e2w2w==1|p3_e2w==1|p3_e5w==1)
		la var STEL "Short-term Endline"
	
	gen LTEL=(p1_e12m==1|p1_e13m==1|p2_e12m==1 | p2_e13m==1 | p3_e13m==1 | p3_e12m==1)
		la var LTEL "Long-term Endline"
	
	gen Unfound_LTEL=0
	replace Unfound_LTEL=1 if surveyed_p1_r5_e==0 & surveyed_p1_r6_e==0 & surveyed_p2_r5_e==0 & surveyed_p2_r6_e==0 & surveyed_p3_r5_e==0 & surveyed_p3_r6_e==0 & r1!=1 & r2!=1 & r3!=1 & r4!=1
		la var Unfound_LTEL "Unfound at long-term endline"
		
	gen Unfound_STEL=0
	replace Unfound_STEL=1 if surveyed_p1_r1_e==0 & surveyed_p1_r2_e==0 & surveyed_p2_r1_e==0 & surveyed_p2_r2_e==0 & surveyed_p3_r1_e==0 & surveyed_p3_r2_e==0 & r5!=1 & r6!=1 & r3!=1 & r4!=1
		la var Unfound_STEL "Unfound at short-term endline"	

	gen unfound = 0
	foreach x in 1 2 3 {
		foreach y in 1 2 5 6 {
			replace unfound=1 if surveyed_p`x'_r`y'_e==0 & p`x'==1 & r`y'==1
			}
		}	
	foreach x in 1 {
	foreach y in 3 4 {
		replace unfound=1 if surveyed_p`x'_r`y'_e==0 & p`x'==1 & r`y'==1
		}
	}	
		la var unfound "Unfound at endline"
		
		egen unfound_any = max(unfound),by(partid)
	//// FINAL TOUCHES: CONSTRUCTION, IMPUTATION & LABELING ////

	
	// a. INTERACTION TERMS 
			foreach x in peerquality_b peerqualitydum_b { 
				qui gen tpassonly_`x' = `x'*tpassonly
				qui gen cashassonly_`x' = `x'*cashassonly
				qui gen tpcashass_`x' = `x'*tpcashass
			}	
			
	// b.  COMBINED BASELINE SELF CONTROL + TIME PREFERENCES
	foreach var in timedecl_b personalitystd_b {
		qui sum `var' if round==1
		gen Z_`var' = (`var'-r(mean))/r(sd)
	}
	egen sctp_b = rowtotal(Z_*), m
	qui sum  sctp_b if round==1
	replace sctp_b = (sctp_b-r(mean))/r(sd)
	drop Z_*
	label var sctp_b "Summary index of self control and time preferences at baseline, Z"


	// c. IMPUTATION
		// o. For variables that we are going to use for heterogeneity analysis, we want to save versions of the variables without imputations
			foreach x in badbehavior_index_b cognitive_score_b ef_score_b timedecl_b riskdecl_b personalitystd_b sctp_b {
				qui gen `x'_noimp = `x'
				la var `x'_noimp "`:var la `x'' (no imputation)"
			}
		// i. For missing observations within phase, we take the phase median
			forvalues i = 1(1)3 {
				foreach x in $base mentalhealth_z_b success_b badbehavior_index_b personalitystd_b total7da_zero_b savstock_100p99_b {
					if "`x'"!="timedecl_b" & "`x'"!="riskdecl_b" & "`x'"!="cognitive_score_b" & "`x'"!="ef_score_b" {
						qui sum `x' if p`i'==1, d
						qui replace `x' = round(r(p50)) if (`x' ==.| `x'==.r |`x'==.d) & p`i'==1
					}
				}
			}

		// ii. For observations missing for the entire phase, we take the sample median
				foreach x in $base mentalhealth_z_b success_b badbehavior_index_b personalitystd_b total7da_zero_b savstock_100p99_b {
					if "`x'"!="timedecl_b" & "`x'"!="riskdecl_b" & "`x'"!="cognitive_score_b" & "`x'"!="ef_score_b" {
						qui sum `x', d
						qui replace `x' = round(r(p50)) if (`x' ==.| `x'==.r |`x'==.d)
					}					
				}		
		
	// d. INVERSE HYPERBOLIC SINE TRANSFORMATIONS
	
			foreach x in e {

				foreach y in profitsump99avg7d {
						local lab : var label `y'_`x'
						qui gen `y'hst_`x' = ln(`y'_`x'+((`y'_`x'^2)+1)^.5)
						qui la var `y'hst_`x' "Hst: `lab'"
					}
				}
				
			foreach x in b {

				foreach y in cashsumprofit4w  {
						local lab : var label `y'_`x'
						qui gen `y'hst_`x' = ln(`y'_`x'+((`y'_`x'^2)+1)^.5)
						qui la var `y'hst_`x' "Hst: `lab'"
					}
				}
				
	// e. Log transformations 
	
			foreach x in b e {
			
				foreach y in savstock {
				
					local lab: var label `y'_`x'
					qui gen `y'log_`x' = ln(1+ `y'_`x')
					qui la var `y'log_`x' "Log: `lab'"
					}
				}
				
			foreach x in e {
			
				foreach y in cshealthedu2wusd csfood3dusd csnonfood2wusd cstot2wusd bizexptot bizstocktot profitsumavg7d {
				
					local lab: var label `y'_`x'
					qui gen `y'log_`x' = ln(1+ `y'_`x')
					qui la var `y'log_`x' "Log: `lab'"
					}
				}
				
			foreach x in b {

               foreach y in cashsumprofit4w {
			   
					local lab: var label `y'_`x'
					qui gen `y'log_`x' = ln(1+ `y'_`x')
					qui la var `y'log_`x' "Log: `lab'"
					}
				}
				
				
				
	* Clean Game 2 Code *
gen threshold = 1000 if inlist(round,1,5)
replace threshold = 500 if inlist(round,2,6)

foreach var in  g11a g11b g11c g11d g11e g11f g11g g11h g11i g11j g11k ///
				g12a g12b g12c g12d g12e g12f g12g g12h g12i g12j g12k {
	gen `var'_s_e = substr(`var'_e,3,4)
	replace `var'_s_e = "" if `var'_s_e == "-Mis"
	destring `var'_s_e, replace
	*arbitrary for missing values*
	replace `var'_s_e = 10000 if `var'_s_e == threshold & `var'_s_e != . 
	}
	
egen min_now = rowmin(g11a_s_e g11b_s_e g11c_s_e g11d_s_e g11e_s_e g11f_s_e g11g_s_e g11h_s_e g11i_s_e g11j_s_e g11k_s_e)
	gen d_rate_now_e = min_now/threshold
	*top code at 4
	replace d_rate_now_e = 4 if d_rate_now_e > 4 & d_rate_now_e < .
	drop min_now

egen min_fut = rowmin(g12a_s_e g12b_s_e g12c_s_e g12d_s_e g12e_s_e g12f_s_e g12g_s_e g12h_s_e g12i_s_e g12j_s_e g12k_s_e)
	gen d_rate_fut_e = min_fut/threshold
	*top code at 4
	replace d_rate_fut_e = 4 if d_rate_fut_e > 4 & d_rate_fut_e < .
	drop min_fut
	
drop *_s_e

foreach time in now fut {
	gen patient_rate_`time'_e = -d_rate_`time'_e + 4 if -d_rate_`time'_e != .
	label var patient_rate_`time'_e "Patience rate from discount rate, `time'"
	}
	
	gen d_rate_e = .5 * (d_rate_now_e + d_rate_fut_e) 
	lab var d_rate_e "Average discount rate, .9 to 4)
	
	gen patient_rate_dsct_e = (patient_rate_now_e + patient_rate_fut_e)/2
	lab var patient_rate_dsct_e "Average patience rate from discount rates, (0-3.1)"
	
	gen inconsistent_rate_dsct_e = d_rate_fut_e - d_rate_now_e
	lab var inconsistent_rate_dsct_e "Inconsistent rate from discount rates (-3.1 to 3.1)"
	
	gen inconsistent_dum_dsct_e = 1 if inconsistent_rate_dsct_e > 0 & inconsistent_rate_dsct_e != . 
		replace inconsistent_dum_dsct_e = 0 if inconsistent_rate_dsct_e <= 0 
		lab var inconsistent_dum_dsct_e "Inconsistent indicator from discount rates"		


** Time preferences measure
foreach q in timedecl_p timedecl_t patient_game_realstd inconsistent_game_realstd patient_game_declstd inconsistent_game_declstd patient_rate_dsct inconsistent_rate_dsct {
	qui sum `q'_e
	gen Z_`q' = (`q'_e-r(mean))/r(sd)
	replace Z_`q' = -Z_`q' if "`q'" == "inconsistent_game_realstd" | "`q'" == "inconsistent_game_declstd" | "`q'" == "inconsistent_rate_dsct" 
}
egen timepref_e = rowtotal(Z_*), m
qui sum timepref_e
replace timepref_e = (timepref_e-r(mean))/r(sd)
drop Z_*
label var timepref_e "Summary index of forward looking preferences, Z"

** Create patience aggregate
foreach q in timedecl_p patient_game_real patient_game_decl patient_rate_dsct {
	qui sum `q'_e
	gen Z_`q' = (`q'_e-r(mean))/r(sd)
	}
egen timepref_p_e = rowtotal(Z_*), m
qui sum timepref_p_e 
replace timepref_p_e  = (timepref_p_e -r(mean))/r(sd)
drop Z_*
label var timepref_p_e "Summary index of patience, Z"

** Create time inconsistency aggregate
foreach q in timedecl_t inconsistent_game_real inconsistent_game_decl inconsistent_rate_dsct {
	qui sum `q'_e
	gen Z_`q' = (`q'_e-r(mean))/r(sd)
	}
	foreach q in timedecl_t {
	replace Z_`q' = -Z_`q'
	}
egen timepref_t_e = rowtotal(Z_*), m
qui sum timepref_t_e 
replace timepref_t_e  = (timepref_t_e -r(mean))/r(sd)
drop Z_*
label var timepref_t_e "Summary index of time inconsistency, Z"

** Create time preference real aggregate
	foreach q in  patient_game_real inconsistent_game_real {
		qui sum `q'_e
		qui gen Z_`q' = (`q'_e-r(mean))/r(sd)
	}
	foreach q in inconsistent_game_real{
			replace Z_`q' = -Z_`q'
		}
	egen timepref_real_e = rowtotal(Z_*), m
qui sum timepref_real_e
replace timepref_real_e  = (timepref_real_e -r(mean))/r(sd)
drop Z_*
label var timepref_real_e "Summary index of real time preferences, Z"

	
			
	// h. CREATE ENDLINE AVERAGES
	**Shorten variable names
	qui gen time_saveproblems_rescz_e= time_decl_saveproblems_rescz_e
	qui gen time_saveproblems_rescz_b= time_decl_saveproblems_rescz_b
	
	** Combining self control, time preferences, and executive function **
		*Self control + time preferences*
		foreach x in personalitystd timepref {
					qui sum `x'_e
					qui gen Z_`x' = (`x'_e-r(mean))/r(sd)
					}
					
				egen sctp_e = rowtotal(Z_*),m 
						qui sum sctp_e
						qui replace sctp_e = (sctp_e-r(mean))/r(sd)
						la var sctp_e "Self Control with Time Preferences"
				drop Z_*
				
		*Self control + executive function*
		foreach x in personalitystd ef_score {
					qui sum `x'_e
					qui gen Z_`x' = (`x'_e-r(mean))/r(sd)
					}
					
				egen scef_e = rowtotal(Z_*),m 
						qui sum scef_e
						qui replace scef_e = (scef_e-r(mean))/r(sd)
						la var scef_e "Self Control with Executive Function"
				drop Z_*		
			
		*Self control + time preferences + executive function*
		foreach x in personalitystd timepref ef_score {
					qui sum `x'_e
					qui gen Z_`x' = (`x'_e-r(mean))/r(sd)
					}
					
				egen sctpef_e = rowtotal(Z_*),m 
						qui sum sctpef_e
						qui replace sctpef_e = (sctpef_e-r(mean))/r(sd)
						la var sctpef_e "Self Control with Time Preferences and Executive Function"
				drop Z_*		
				
		
		
	
			
		* Occupational choice construction
		* Create average for each outcome variable
		local cond "if (p1_e5m==1 | p2_e2wks ==1 | p2_e2w2w ==1| p1_e7m==1 | p1_e12m==1 | p1_e13m==1 | p3_e2w==1 | p3_e5w==1 | p2_e12m ==1 | p2_e13m ==1 | p3_e12m ==1 | p3_e13m ==1)" 

		foreach x in contract shop table buysell pettytrade trade office carload carwash moto carryload guard houseclswp scavenge beg farm drugsell stealing gambling smallbiz constr fish goldrubber other {
			egen `x'7dhrtotb_e = rowmean(`x'7dhrstot_e `x'prev7dhrstot_e)
			}
				
		egen nonaghighhouravg7d_e = rowtotal(trade7dhrtotb_e office7dhrtotb_e) `cond' ,m

		egen nonagbizhouravg7d_e = rowtotal(shop7dhrtotb_e table7dhrtotb_e buysell7dhrtotb_e pettytrade7dhrtotb_e ///
											smallbiz7dhrtotb_e) `cond',m
											
		egen nonagwagehouravg7d_e = rowtotal(contract7dhrtotb_e  carload7dhrtotb_e carwash7dhrtotb_e ///
											 moto7dhrtotb_e carryload7dhrtotb_e guard7dhrtotb_e houseclswp7dhrtotb_e /// 
											 constr7dhrtotb_e other7dhrtotb_e) `cond',m

		egen agriculhouravg7d_e = rowtotal(farm7dhrtotb_e fish7dhrtotb_e) `cond',m

		egen illicithouravg7d_e = rowtotal(scavenge7dhrtotb_e beg7dhrtotb_e drugsell7dhrtotb_e ///
											stealing7dhrtotb_e gambling7dhrtotb_e ///
											goldrubber7dhrtotb_e) `cond',m

		egen totalhouravg7d_e = rowtotal(illicithouravg7d_e agriculhouravg7d_e ///
										nonagwagehouravg7d_e nonagbizhouravg7d_e nonaghighhouravg7d_e) `cond',m
			
		foreach x in houravg7d_e nonaghighhouravg7d_e nonagbizhouravg7d_e nonagwagehouravg7d_e agriculhouravg7d_e illicithouravg7d_e {
			replace `x' = 126 if `x' >= 126 & `x' != . 
		}	
			
	
	
	****************************************
	* INDEX CONSTRUCTIONS *
	****************************************

	* 3. PRESENT ORIENTATION FAMILY INDEX *

	egen selfcontrolnolo_e = rowmean(impulsivestd_resc_e rewardrespstd_resc_e conscientiousstd_e gritstd_e)
		qui sum selfcontrolnolo_e if round==1 
		qui replace selfcontrolnolo_e = (selfcontrolnolo_e-r(mean))/r(sd)  if round==1
		qui sum selfcontrolnolo_e if round==5
		qui replace selfcontrolnolo_e = (selfcontrolnolo_e-r(mean))/r(sd)  if round==5


		
	* 4. IDENTITY/IMAGE INDEX *
	* Prosocial index without trust
	foreach x in groups groupleadindex publicgoodcontrnumb {
		sum `x'_e
		gen Z_`x' = (`x'_e-r(mean))/r(sd)
		}
	egen prosocial_e = rowmean(Z_*)
	sum prosocial_e
	replace prosocial_e = (prosocialindex_e-r(mean))/r(sd) 
	la var prosocial_e "Prosocial behavior index (no trust), Z-score"
	drop Z_*	
	
	
	// For Index creation
	global index "violatt personalitystd attstchinamanbeat attstblackmoney  attstnightops_resc attsttaxiwallet attstmoneydroptake attstfamilylec attstmoneybagtake attstmoneyhangtake attstroomvaluablestake attselfdrugsell attstknownindiv attstifreturn nvstrangerrob nvowetakesthg nvknowncriminal nvstorekeeperpunish_resc nvbeatwoman nvdestroyproperty nvstealfriendsgirl nvcorruptleaderbeaten nvbeatwife nvgirlrape pvtalkdemstdum pvtalkpaldum pvhypdemstpaid  pvhyppalpaid pvhyppalpaid200ld pvtalkdemstwcheatdum pvtalkpalwcheatdum pvhypdemstpaidwcheat  pvhyppalpaidwcheat pvhyppalpaid200ldwcheat badreact_resc badadvice_resc hardjokes_resc baddestroy_resc cheat_resc troublesome_resc frustrated_resc threaten_resc takethings_resc selfdiscipline_resc asb_reactlose_resc asb_reacthit_resc asb_reactdefend_resc asb_reacttease_resc asb_proontop_resc asb_provandalize_resc asb_procompetitor_resc asb_prophysforce_resc asb_procuss_resc fightbigneigh fightweapon fightbigleader fightbigpolice carryweapon drugssellever stealtakethingsx stealmistakecorrx stealscrapex stealpickpocketx stealscamx stealblackdeedx stealmuggerx stealarmedrobx arrested bimpls_buy_resc bimpls_act_resc bimpls_talk_resc bimpls_squirm_resc  bimpls_concentrate_resc bimpls_present_resc bimpls_control_resc  time_decl_regretspend_resc prsv_overcome_resc prsv_ambitious_resc prsv_discourage_resc prsv_achieveimp_resc prsv_driven_resc prsv_changeplan_resc prsv_achievenoimp_resc cnsc_prepare_resc cnsc_details_resc cnsc_doitright_resc cnsc_plans_resc cnsc_getby_resc cnsc_work_resc cnsc_shirk_resc cnsc_complete_resc bas_goallout_resc bas_noholds_resc bas_doforfun_resc bas_keepatit_resc bas_feelexcite_resc bas_seeopp_resc bas_feelstrongly_resc bas_wincontest_resc"

					
	foreach x in $dvs_3 $dvs_4 $dvs_6 $dvs_7 $dvs_8 $dvs_d6 $dvs_e7  ///
		$dvs_d1 $dvs_d2 $dvs_d3 $dvs_d4 $dvs_d5 ///
		impulsive conscientious grit rewardresp ///
		neurotic locuscontr selfesteem patient_game_real ///
		inconsistent_game_real risk_game_real asb hostility $index ///
		asbhostil disputes_all disputes_all_z carryweapon drugssellever 	///
		stealnb arrested domabuse_z ///
		bimpls_buy_resc  bimpls_act_resc  bimpls_talk_resc  bimpls_squirm_resc  ///
		bimpls_concentrate_resc  bimpls_present_resc  bimpls_control_resc  time_decl_regretspend_resc	 ///		
		bas_goallout_resc bas_noholds_resc bas_doforfun_resc bas_keepatit_resc bas_feelexcite_resc ///
		bas_seeopp_resc bas_feelstrongly_resc bas_wincontest_resc ///
		cnsc_prepare_resc cnsc_details_resc cnsc_doitright_resc cnsc_plans_resc cnsc_getby_resc ///
		cnsc_work_resc cnsc_shirk_resc cnsc_complete_resc ///
		prsv_overcome_resc prsv_ambitious_resc prsv_discourage_resc prsv_achieveimp_resc ///
		prsv_driven_resc prsv_changeplan_resc prsv_achievenoimp_resc ///
		badreact_resc badadvice_resc hardjokes_resc baddestroy_resc cheat_resc 			///
								troublesome_resc frustrated_resc threaten_resc takethings_resc 			///
								selfdiscipline_resc asb_reactlose_resc asb_reacthit_resc 				///
								asb_reactdefend_resc asb_reacttease_resc asb_proontop_resc 				///
								asb_provandalize_resc asb_procompetitor_resc asb_prophysforce_resc 		///
								asb_procuss_resc														///
								fightbigneigh fightweapon fightbigpolice								///
								carryweapon 															///
								drugssellever impulsivestd_resc rewardrespstd_resc conscientiousstd gritstd ///
								stealtakethingsx stealmistakecorrx stealscrapex stealpickpocketx 		///
								stealscamx stealblackdeedx stealmuggerx stealarmedrobx					///
								arrested 																///
								maccuse_resc mthreat_resc minsult_resc mhit_resc						///
								A_2timesec_resid A_3timesec_resid A_2error_resid A_3error_resid 		///
								maze3firsttouch_std maze3backtrack_std_resc backdigscore_resid 			///
								time_decl_spendquickz th_avdmnywstingfrnds_rescz th_avdthvngfrnds_rescz ///
								time_decl_celebratez time_saveproblems_rescz depression distress		///
								time_decl_patienceladderz time_decl_patient_rescz patient_game_realstd ///
								timedecl_p timedecl_t time_decl_saveproblems_resc time_decl_patienceladder ///
								time_decl_patient_resc patient_game_real patient_game_decl patient_rate_dsct ///
								time_decl_spendquick th_avdmnywstingfrnds_resc time_decl_celebrate ///
								inconsistent_game_real	inconsistent_game_decl inconsistent_rate_dsct ///
								inconsistent_game_realstd timepref  profitsump99avg7d cstot2wusd wealth_indexstd attviolence attcriminality politicalviol ///
								asbhostilstd crimes2wx drugsell2wx stealnb stealtakethingsx stealmistakecorrx ///
								stealscrapex stealpickpocketx stealscamx stealblackdeedx stealmuggerx stealarmedrobx arrested ///
								prosocial selfcontrolnolo patient_game_realstd ///
								inconsistent_game_realstd patient_game_declstd inconsistent_game_declstd patient_rate_dsct inconsistent_rate_dsct ///
								baddo_resc badhear_resc badsad_resc badtired_resc badeat_resc badimportant_resc badspoiled_resc ///
								badtalk_resc  badfrust_resc badspirit_resc baddry_resc badsat_resc badburn_resc {
			cap qui egen `x'_stav = mean(`x'_e) if round<=2, by(partid)
				cap	qui la var `x'_stav "ST Avg:`:var lab `x'_e'"
			cap qui egen `x'_ltav = mean(`x'_e) if round==5 | round == 6, by(partid)
				cap qui la var `x'_ltav "LT Avg:`:var lab `x'_e'"
			
	}
	qui egen unfound_wave = min(unfound) if round<=2, by(partid)
		qui egen temp = min(unfound) if round == 5 | round == 6, by(partid)
		qui replace unfound_wave = temp if round == 5 | round == 6
		qui la var unfound_wave "Unfound for BOTH surveys in this (Short term or Long Term) wave"

	
	// j. Create differences 
	foreach v in impulsive conscientious grit rewardresp ///
		neurotic locuscontr selfesteem patient_game_real ///
		inconsistent_game_real risk_game_real asb hostility ///
		disputes_serious_all carryweapon ///
		drugssellever stealnb arrested drinkboozeever grassever harddrugsever 		///
		profitsump99avg7d wealth_indexstd savstockp99 		///
		homeless houravg7d illicit7dhrsavg formal7dhrsavg informal7dhrsavg {
			qui gen `v'_diff = `v'_e - `v'_b
			qui la var `v'_diff "`v': baseline to endline difference"
	}
	
	// Merge in Class Variables
	drop _merge

	// Create cluster units //
	
	tostring phase, replace
	gen neighborhoodphase = regneighborhood + phase
	destring phase, replace
	
	// Cap occupational choice hours at 99% percentile
	foreach x in illicithouravg7d_e agriculhouravg7d_e nonagwagehouravg7d_e nonagbizhouravg7d_e nonaghighhouravg7d_e			{
		qui sum `x', d
		qui replace `x' = r(p99) if `x'>r(p99) & `x'!=.
	}

	/* Creating Grant Variables*/
	 		
	g grant_consump_e = grantconsumed_e + grantpdrent_e + grantluxuries_e + grantother_e
		la var grant_consump_e "Grant: Consumption"
	g grant_durassets_e = grantassets_e
		la var grant_durassets_e "Grant: Durable Assets"
	g grant_drugalc_e = grantdagambsex_e
		la var grant_drugalc_e "Grant: Drugs, Alcohol, Gambling, & Sex"
	g grant_gifts_e = grantgaveaway_e
		la var grant_gifts_e "Grant: Gifts and transfers to others"
	g grant_bizinvstmnt_e = grantinvest_e + grantbizexp_e 
		la var grant_bizinvstmnt_e "Grant: Business Investments and Expenses"
	g grant_savings_e = grantsvgsordebtpd_e + grantunspent_e
		la var grant_savings_e "Grant: Savings and Debt Payments"
	g grant_healtheduc_e = granteduhealth_e
		la var grant_healtheduc_e "Grant: Health and Education"
	
	local grant_types "grant_consump grant_durassets grant_drugalc grant_gifts grant_bizinvstmnt grant_savings grant_healtheduc"
		
	egen grant_total_e=rowtotal(grant_consump_e grant_durassets_e grant_drugalc_e grant_gifts_e grant_bizinvstmnt_e grant_savings_e grant_healtheduc_e)
		la var grant_total_e "Grant: Total"
		
	foreach q in `grant_types' {
		local lbl : variable label `q'_e
		gen `q'_prcnt_e = `q'_e/grant_total_e
		label var `q'_prcnt_e "`lbl' - Percent"
		}	
			
	** Alternate form of compliance: attend majority of all sessions
	egen attend_n = rowtotal(attendd*) if tpassigned==1
	*Missing first week attendance data so assume everyone who attended at least one also attended first 3 sessions
	replace attend_n = attend_n + 3 if tpassigned==1 & attend_n != 0

	gen attend_80 = 1 if attend_n > 19 & attend_n < .
	replace attend_80 = 0 if attend_n <= 19

	
/* Lots of Index Creations Coming Up.. */	
	
* Create Equally Weighted Endline Variables *
* Average of averages
* ASB with domestic violence
		
	foreach p in st lt {
		foreach v in asbhostil disputes_all_z carryweapon drugssellever 	///
		stealnb arrested domabuse_z { 
			sum `v'_`p'av
			gen BB_`v'_std = (`v'_`p'av - r(mean))/r(sd)
		}
	
	egen badbehavior_index_`p' = rowmean ( BB_*)
	sum badbehavior_index_`p'
		qui replace badbehavior_index_`p' = (badbehavior_index_`p' - r(mean))/r(sd)
	la var badbehavior_index_`p' "Average of Averages - Bad Behavior"
		drop BB_*
	}
	
* ASB w.out domestic violence		
	foreach p in st lt {
		foreach v in drugssellever stealnb disputes_all_z carryweapon arrested asbhostil { 
			sum `v'_`p'av
			gen BB_`v'_std = (`v'_`p'av - r(mean))/r(sd)
		}	
	
	egen badbehavior_index2_`p' = rowmean(BB_*)
	sum badbehavior_index2_`p'
		qui replace badbehavior_index2_`p' = (badbehavior_index2_`p' - r(mean))/r(sd)
	la var badbehavior_index2_`p' "Average - Bad Behavior, no domestic abuse"
		drop BB_*
	}


* Wealth
foreach p in st lt {
		foreach v in profitsump99avg7d cstot2wusd wealth_indexstd { 
			sum `v'_`p'av
			gen Z_`v' = (`v'_`p'av - r(mean))/r(sd)
		}
	
	egen success_`p' = rowmean(Z_*)
	
	sum success_`p'
		qui replace success_`p' = (success_`p' - r(mean))/r(sd)
	la var success_`p' "Standardized Average of business success"
		drop Z_*
	}
		
	local dv_personalitystd = "timedecl_p patient_game_real patient_game_decl patient_rate_dsct timedecl_t inconsistent_game_real inconsistent_game_decl inconsistent_rate_dsct"
	local switch = " inconsistent_game_real inconsistent_game_decl inconsistent_rate_dsct"
									
	foreach p in st lt {
	
		foreach x in `dv_personalitystd' {
			qui sum `x'_`p'av, 
			qui gen Z_`x' = (`x'_`p'av-r(mean))/r(sd)
			}
		
		foreach x in `switch' {
			replace Z_`x' = -Z_`x'
		}
		
		egen timepref_`p' = rowtotal(Z_* ),m 
				qui sum timepref_`p'
				qui replace timepref_`p' = (timepref_`p'-r(mean))/r(sd)
				la var timepref_`p' "Index of TP, `p' average"
		drop Z_*
		
	}
		
	** Final family outcomes	
	
	foreach round in st lt {
	
		* 1. ECON FAMILY INDEX *
		foreach x in profitsump99avg7d wealth_indexstd cstot2wusd ///
		savstockp99 homeless bizexptotp99 bizstocktotp99 houravg7d {
				qui sum `x'_`round'
				qui gen Z_`x' = (`x'_`round'-r(mean))/r(sd)
				}
		foreach x in homeless {
			qui replace Z_`x' = -Z_`x'
		}
				
		egen fam_econ_`round' = rowtotal(Z_*),m 
		qui sum fam_econ_`round'
		qui replace fam_econ_`round' = (fam_econ_`round'-r(mean))/r(sd)
		la var fam_econ_`round' "Family index: economic variables"
		drop Z_*
		
		* 2. ASB FAMILY INDEX *
		gen fam_asb_`round' = badbehavior_index_`round'
		la var fam_asb_`round' "Family index: antisocial behaviors"
			
		* 3. IDENTITY/IMAGE INDEX *
		foreach x in attviolencestd attcriminalitystd politicalviolstd appearanceindex prosocial {
				qui sum `x'_`round'
				qui gen Z_`x' = (`x'_`round'-r(mean))/r(sd)
				}
		foreach x in attviolencestd attcriminalitystd politicalviolstd {
			qui replace Z_`x' = -Z_`x'
		}
				
		egen fam_identity_`round' = rowtotal(Z_*),m 
		qui sum fam_identity_`round'
		qui replace fam_identity_`round' = (fam_identity_`round'-r(mean))/r(sd)
		la var fam_identity_`round' "Family index: identity"
		drop Z_*

		* 4. Mental health
		foreach x in neuroticstd selfesteemstd ///
		 wellbeing locuscontrstd depression distress {
			sum `x'_`round'
			gen Z_`x' = (`x'_`round'-r(mean))/r(sd)
			}
		foreach x in neuroticstd depression distress  {
			replace Z_`x' = - Z_`x'
		}	
		egen fam_mental_`round' = rowmean(Z_*)
		sum fam_mental_`round'
		replace fam_mental_`round' = (fam_mental_`round'-r(mean))/r(sd) 
		la var fam_mental_`round' "Family index: mental health"
		drop Z_*
		
		* Mental: Positive self regard
		foreach x in selfesteemstd wellbeing locuscontrstd  neuroticstd {
			sum `x'_`round'
			gen Z_`x' = (`x'_`round'-r(mean))/r(sd)
			}
		
		foreach x in neuroticstd  {
			replace Z_`x' = - Z_`x'
		}	
		
		egen fam_mental_pos_`round' = rowmean(Z_*)
		sum fam_mental_pos_`round'
		replace fam_mental_pos_`round' = (fam_mental_pos_`round'-r(mean))/r(sd) 
		la var fam_mental_pos_`round' "Family index: mental health, positive self image"
		drop Z_*
		
		* Mental: Depresson/distress
		foreach x in depression distress {
			sum `x'_`round'
			gen Z_`x' = (`x'_`round'-r(mean))/r(sd)
			}
		
		egen fam_mental_dep_`round' = rowmean(Z_*)
		sum fam_mental_dep_`round'
		replace fam_mental_dep_`round' = (fam_mental_dep_`round'-r(mean))/r(sd) 
		la var fam_mental_dep_`round' "Family index: mental health, depression/distress"
		drop Z_*
		
		* 5. Substance abuse
		gen fam_substance_`round' = subabuse_`round'
		
		* 6. Social network
		gen fam_network_`round' = socialnetwork_`round'		

	}

	
***** 3 main outcomes for pooling
***   Weighted as in main table	
	foreach p in e {
	
	* Family: ASB
		foreach v in asbhostil disputes_all_z carryweapon drugssellever 	///
		stealnb arrested domabuse_z { 
			cap sum `v'_`p'
			cap gen BB_`v'_std = (`v'_`p' - r(mean))/r(sd)
		}
		egen fam_asb_`p' = rowtotal( BB_*), m
		qui sum fam_asb_`p'
		qui replace fam_asb_`p' = (fam_asb_`p' - r(mean))/r(sd) 
		la var fam_asb_`p' "Family: ASB"
		drop BB_*
	
	* Family: Econ
		foreach v in profitsump99avg7d wealth_indexstd cstot2wusd ///
		savstockp99 homeless bizexptotp99 bizstocktotp99 houravg7d {
				qui sum `v'_`p'
				qui gen Z_`v' = (`v'_`p'-r(mean))/r(sd)
				}
		foreach v in homeless {
			qui replace Z_`v' = -Z_`v'
		}
		
		egen fam_econ_`p' = rowtotal( Z_*), m
		qui sum fam_econ_`p'
		qui replace fam_econ_`p' = (fam_econ_`p' - r(mean))/r(sd) 
		la var fam_econ_`p' "Family: econ"
		drop Z_*
			
	* Family: mental
	
	 foreach x in distress depression neuroticstd selfesteemstd ///
		appearanceindex wellbeing locuscontrstd {
			sum `x'_`p'
			gen Z_`x' = (`x'_`p'-r(mean))/r(sd)
			}
		foreach x in distress depression neuroticstd  {
			replace Z_`x' = - Z_`x'
		}	
		egen mental_`p' = rowtotal(Z_*),m
		sum mental_`p'
		replace mental_`p' = (mental_`p'-r(mean))/r(sd) 
		la var mental_`p' "Family index: mental health"
		drop Z_*
	
	* Family: Identity
	foreach x in attviolencestd attcriminalitystd politicalviolstd appearanceindex prosocial {
				qui sum `x'_`p'
				qui gen Z_`x' = (`x'_`p'-r(mean))/r(sd)
				}
		foreach x in attviolencestd attcriminalitystd politicalviolstd {
			qui replace Z_`x' = -Z_`x'
		}
				
		egen identity_`p' = rowtotal(Z_*),m 
		qui sum identity_`p'
		qui replace identity_`p' = (identity_`p'-r(mean))/r(sd)
		la var identity_`p' "Family index: income"
		drop Z_*
		
		
	* Family: mechanisms
		foreach v in timepref selfcontrolnolo identity mental subabuse socialnetwork {
				qui sum `v'_`p'
				qui gen Z_`v' = (`v'_`p'-r(mean))/r(sd)
				}
		foreach v in subabuse {
			qui replace Z_`v' = -Z_`v'
		}
		
		egen mech_allexceptef_`p' = rowtotal( Z_*), m
		qui sum mech_allexceptef_`p'
		qui replace mech_allexceptef_`p' = (mech_allexceptef_`p' - r(mean))/r(sd) 
		la var mech_allexceptef_`p' "Family: mechanisms"
			drop Z_*
		}	
		
*****   Same weight for each component
	foreach p in e {
	
	* Family: ASB
		foreach v in badreact_resc_e badadvice_resc_e hardjokes_resc_e baddestroy_resc_e cheat_resc_e ///
		troublesome_resc_e frustrated_resc_e threaten_resc_e takethings_resc_e selfdiscipline_resc_e  ///
		asb_reactlose_resc_e asb_reacthit_resc_e asb_reactdefend_resc_e asb_reacttease_resc_e  ///
		asb_proontop_resc_e asb_provandalize_resc_e asb_procompetitor_resc_e asb_prophysforce_resc_e ///
		asb_procuss_resc_e fightbigneigh_e fightweapon_e fightbigleader_e fightbigpolice_e fine_e carryweapon_e ///
		drugssellever_e stealtakethingsx_e stealmistakecorrx_e stealscrapex_e stealpickpocketx_e stealscamx_e ///
		stealblackdeedx_e stealmuggerx_e stealarmedrobx_e arrested_e { 
			cap sum `v'
			cap gen BB_`v'_std = (`v' - r(mean))/r(sd)
		}
		egen fam_asb_ew_z_`p' = rowtotal( BB_*), m
		qui sum fam_asb_ew_z_`p'
		qui replace fam_asb_ew_z_`p' = (fam_asb_ew_z_`p' - r(mean))/r(sd) 
		la var fam_asb_ew_z_`p' "Family: ASB, equally weighted all components"
		drop BB_*
	
	* Family: Econ (Weighting is the same as main index
		gen fam_econ_ew_z_`p' =  fam_econ_`p' 
			
	* Family: Mechanisms
	
	 foreach x in distress depression neuroticstd selfesteemstd ///
		appearanceindex wellbeing locuscontrstd attviolencestd ///
		attcriminalitystd politicalviolstd prosocial ///
		timepref_p timepref_t impulsivestd  conscientiousstd gritstd rewardrespstd ///
		drinkboozeever grassever harddrugsever peerqualitystd famsupportindex rel_commanders patronlvl {
			sum `x'_`p'
			gen Z_`x' = (`x'_`p'-r(mean))/r(sd)
			}
		foreach x in distress depression neuroticstd  attviolencestd ///
		attcriminalitystd politicalviolstd impulsivestd rewardrespstd drinkboozeever grassever harddrugsever {
			replace Z_`x' = - Z_`x'
		}	

		egen mech_allexceptef_ew_z_`p' = rowtotal( Z_*), m
		qui sum mech_allexceptef_ew_z_`p'
		qui replace mech_allexceptef_ew_z_`p' = (mech_allexceptef_`p' - r(mean))/r(sd) 
		la var mech_allexceptef_ew_z_`p' "Family: mechanisms"
			drop Z_*
	
	}		
	
		
 
* All mechanisms
local round_st "round==1"
local round_lt "round==5"
foreach p in st lt { 
	foreach v in timepref selfcontrolnolo fam_identity fam_mental ///
			fam_substance fam_network {
		cap sum `v'_`p' if `round_`p''
		cap gen BB_`v'_`p' = (`v'_`p' - r(mean))/r(sd) if `round_`p''
	}

	egen mech_allexceptef_`p'= rowtotal(BB_*_`p'),m
	qui sum mech_allexceptef_`p' if `round_`p''
	qui replace  mech_allexceptef_`p' = (mech_allexceptef_`p'- r(mean))/r(sd) if `round_`p''
	la var  mech_allexceptef_`p' "Summary index of mechanisms, TP + SC + ID + 3"
	drop BB_*
}

// i. COVARIANCE WEIGHTS

* Create Covariance-Weighted Index for Average
local index "fam_asb fam_econ mech_allexceptef"
local indexlist_fam_asb "disputes_all drugssellever stealnb arrested asbhostil carryweapon domabuse_z"
local indexlist_fam_econ "cstot2wusd profitsump99avg7d wealth_indexstd savstockp99 houravg7d homeless"
local indexlist_mech_allexceptef "timepref selfcontrolnolo fam_identity fam_mental fam_substance fam_network"

foreach y in `index' {

	foreach term in st lt {
	
	local indexlist_`y'_Z 
	local num : word count `indexlist_`y''
	
	* Standardize All Variables
	foreach q in `indexlist_`y'' {
		qui sum `q'_`term'
		gen Z_`q' = (`q'_`term'-r(mean))/r(sd)
		local indexlist_`y'_Z `indexlist_`y'_Z' Z_`q'
	}
	
	* Flip order
	foreach var in homeless fam_substance  {
		cap replace Z_`var' = -Z_`var'
		}
		

	* Get Covariance Matrix
	corr `indexlist_`y'_Z' if inlist(round,1,2,5,6), cov
	matrix a = r(C)
	drop Z_*

	* Inverse
	matrix b = inv(a)

	* Multiply by Column Vector of 1's to get row sum
	matrix X1 = J(`num',1,1)
	matrix B1 = b*X1
	matrix list B1
	
	* Retrieve variable weights
	local i = 0
	local `y'_w_sum = 0
	foreach v in `indexlist_`y'' {
		local ++i
		local `y'_`i' = B1[`i',1]
	* Total Weight sum
		local `y'_w_sum = ``y'_w_sum'+ ``y'_`i''
	* Product-Sum
		qui gen cov_w_`i' = `v'_`term' * ``y'_`i''
		
	if "`v'" == " homeless" | "`v'" == "fam_substance" {
			replace cov_w_`i' = -cov_w_`i'
		}
	}
	
	
	* Sum of Product-Sums
	egen `y'_cov_sum = rowtotal(cov_w_*), m

	* Standardize by sum of all weights
	qui gen `y'_cov_`term' = `y'_cov_sum/``y'_w_sum'
	cap local lab: var label `y'_e
	*label var `y'_cov_`term' "Cov-Index: `lab'"
	drop cov_w_* *_cov_sum
	
	* Normalize 
	qui sum `y'_cov_`term'
	replace `y'_cov_`term' = (`y'_cov_`term'-r(mean))/r(sd)
	** This creates the Missings Filled in Index ** 
	cap label var `y'_cov_`term' "Cov-Index, Avg of Avg, Z: `lab'"

	}
}		



* Create Covariance-Weighted Index for Average
local index "fam_asb"
local indexlist_fam_asb "disputes_all drugssellever stealnb arrested asbhostil carryweapon "

foreach y in `index' {

	foreach term in st lt {
	
	local indexlist_`y'_Z 
	local num : word count `indexlist_`y''
	
	* Standardize All Variables
	foreach q in `indexlist_`y'' {
		qui sum `q'_`term'
		gen Z_`q' = (`q'_`term'-r(mean))/r(sd)
		local indexlist_`y'_Z `indexlist_`y'_Z' Z_`q'
	}
	
	* Get Covariance Matrix
	corr `indexlist_`y'_Z' if inlist(round,1,2,5,6), cov
	matrix a = r(C)
	drop Z_*

	* Inverse
	matrix b = inv(a)

	* Multiply by Column Vector of 1's to get row sum
	matrix X1 = J(`num',1,1)
	matrix B1 = b*X1
	matrix list B1
	
	* Retrieve variable weights
	local i = 0
	local `y'_w_sum = 0
	foreach v in `indexlist_`y'' {
		local ++i
		local `y'_`i' = B1[`i',1]
	* Total Weight sum
		local `y'_w_sum = ``y'_w_sum'+ ``y'_`i''
	* Product-Sum
		qui gen cov_w_`i' = `v'_`term' * ``y'_`i''
	
	foreach l in `switch' {
		if "`v'" == "`l'" {
		replace cov_w_`i' = -cov_w_`i'
		}
	}
	}

	* Sum of Product-Sums
	egen `y'_cov_sum = rowtotal(cov_w_*), m

	* Standardize by sum of all weights
	qui gen `y'_cov2_`term' = `y'_cov_sum/``y'_w_sum'
	local lab: var label `y'_e
	drop cov_w_* *_cov_sum
	
	* Normalize 
	qui sum `y'_cov2_`term'
	replace `y'_cov2_`term' = (`y'_cov2_`term'-r(mean))/r(sd) 
	label var `y'_cov2_`term' "Cov-Index, Avg (no domestic violence), Z: `lab'"

	}
	}			
	


			
// i. CREATE ATTRITION SCENARIOS

	
		foreach v in fam_econ fam_asb mech_allexceptef {
			foreach scenario in 9010 7525 5050 1000 maxmin {
				foreach t in st lt {	
					qui gen `v'_`t'`scenario' = `v'_`t'
					la var `v'_`t'`scenario' "Attrition scenario `scenario', `v'_`t'"
				}
			}
		}
		
				* Increasing = good
		foreach v in fam_econ  mech_allexceptef  {	
			forv p = 0/2 {	
					
					* short term * 
					qui sum `v'_st if phase == `p' & control != 1, d
					if r(N) {
						local min_st = r(min)
					}
				
					qui sum `v'_st if phase == `p' & control == 1, d
					if r(N) { 
						local max_st = r(max)
					}
					
					qui sum `v'_st if phase == `p', d
					
					if r(N) {
						local mean_st = r(mean)
						local sd_st = r(sd)
					
						qui replace `v'_st9010 = `mean_st' + .1*`sd_st' if control == 1 & phase == `p' & unfound_wave == 1 
						qui replace `v'_st9010 = `mean_st' - .1*`sd_st' if control != 1 & phase == `p' & unfound_wave == 1

						qui replace `v'_st7525 = `mean_st' + .25*`sd_st' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_st7525 = `mean_st' - .25*`sd_st' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_st5050 = `mean_st' + .50*`sd_st' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_st5050 = `mean_st' - .50*`sd_st' if control != 1 & phase == `p' & unfound_wave== 1
						
						qui replace `v'_st1000 = `mean_st' + `sd_st' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_st1000 = `mean_st' - `sd_st' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_stmaxmin = `max_st' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_stmaxmin = `min_st' if control != 1 & phase == `p' & unfound_wave == 1
						} 
						
						
					* long term * 
					qui sum `v'_lt if phase == `p' & control != 1, d
					if r(N) {
						local min_lt = r(min)
					}
				
					qui sum `v'_lt if phase == `p' & control == 1, d
					if r(N) { 
						local max_lt = r(max)
					}
					
					qui sum `v'_lt if phase == `p', d
					
					if r(N) {
						local mean_lt = r(mean)
						local sd_lt = r(sd)
					
						qui replace `v'_lt9010 = `mean_lt' + .1*`sd_lt' if control == 1 & phase == `p' & unfound_wave == 1 
						qui replace `v'_lt9010 = `mean_lt' - .1*`sd_lt' if control != 1 & phase == `p' & unfound_wave == 1

						qui replace `v'_lt7525 = `mean_lt' + .25*`sd_lt' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_lt7525 = `mean_lt' - .25*`sd_lt' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_lt5050 = `mean_lt' + .50*`sd_lt' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_lt5050 = `mean_lt' - .50*`sd_lt' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_lt1000 = `mean_lt' + `sd_lt' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_lt1000 = `mean_lt' - `sd_lt' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_ltmaxmin = `max_lt' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_ltmaxmin = `min_lt' if control != 1 & phase == `p' & unfound_wave == 1

					} 
			}
		}
		
		
					* decreasing = good
		foreach v in  fam_asb  {	
			forv p = 0/2 {	
					
					* short term * 
					qui sum `v'_st if phase == `p' & control != 1, d
					if r(N) {
						local min_st = r(max)
					}
				
					qui sum `v'_st if phase == `p' & control == 1, d
					if r(N) { 
						local max_st = r(min)
					}
					
					qui sum `v'_st if phase == `p', d
					
					if r(N) {
						local mean_st = r(mean)
						local sd_st = r(sd)
					
						qui replace `v'_st9010 = `mean_st' - .1*`sd_st' if control == 1 & phase == `p' & unfound_wave == 1 
						qui replace `v'_st9010 = `mean_st' + .1*`sd_st' if control != 1 & phase == `p' & unfound_wave == 1

						qui replace `v'_st7525 = `mean_st' - .25*`sd_st' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_st7525 = `mean_st' + .25*`sd_st' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_st5050 = `mean_st' - .50*`sd_st' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_st5050 = `mean_st' + .50*`sd_st' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_st1000 = `mean_st' - `sd_st' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_st1000 = `mean_st' + `sd_st' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_stmaxmin = `max_st' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_stmaxmin = `min_st'  if control != 1 & phase == `p' & unfound_wave == 1
						} 
						
						
					* long term * 
					qui sum `v'_lt if phase == `p' & control != 1, d
					if r(N) {
						local min_lt = r(max)
					}
				
					qui sum `v'_lt if phase == `p' & control == 1, d
					if r(N) { 
						local max_lt = r(min)
					}
					
					qui sum `v'_lt if phase == `p', d
					
					if r(N) {
						local mean_lt = r(mean)
						local sd_lt = r(sd)
					
						qui replace `v'_lt9010 = `mean_lt' - .1*`sd_lt' if control == 1 & phase == `p' & unfound_wave == 1 
						qui replace `v'_lt9010 = `mean_lt' + .1*`sd_lt' if control != 1 & phase == `p' & unfound_wave == 1

						qui replace `v'_lt7525 = `mean_lt' - .25*`sd_lt' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_lt7525 = `mean_lt' + .25*`sd_lt' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_lt5050 = `mean_lt' - .50*`sd_lt' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_lt5050 = `mean_lt' + .50*`sd_lt' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_lt1000 = `mean_lt' - `sd_lt' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_lt1000 = `mean_lt' + `sd_lt' if control != 1 & phase == `p' & unfound_wave == 1
						
						qui replace `v'_ltmaxmin = `max_lt' if control == 1 & phase == `p' & unfound_wave == 1
						qui replace `v'_ltmaxmin = `min_lt'  if control != 1 & phase == `p' & unfound_wave == 1

					} 
			}
		}
		
	// New (Oct 16) - BL Version of EL variables
			
		* ASB
		foreach v in drugssellever_b steals_b disputes_all_b asbhostil_b {
			qui sum `v',d 
			gen Z_`v' = (`v' - r(mean))/r(sd)
		}
		egen bl_asb_b = rowtotal(Z_*)
		la var bl_asb_b "Baseline version of endline ASB"
		drop Z_*
		
		* ECON
		foreach v in profitsump99avg7d_b wealth_indexstd_b homeless_b savstockp99_b total7da_zero_b {
			qui sum `v',d 
			gen Z_`v' = (`v' - r(mean))/r(sd)
		}
		foreach v in homeless_b {
			replace Z_`v' = -Z_`v'
		}
		egen bl_econ_b = rowtotal(Z_*)
		la var bl_econ_b "Baseline version of endline econ"
		drop Z_*
			
		* TP
		foreach v in patient_game_real_b inconsistent_game_resc_b risk_game_resc_b timedecl_b riskdecl_b {
			qui sum `v', d 
			gen Z_`v' = (`v' - r(mean))/r(sd)
		}
		foreach v in timedecl_b patient_game_real_b {
			replace Z_`v' = - Z_`v'
		}
		egen bl_tp_b = rowtotal(Z_*)
		la var bl_tp_b "Baseline version of endline TP"
		drop Z_*

		* SC
		foreach v  in conscientious_b  grit_b rewardresp_b impulsive_b  {
			qui sum `v',d 
			gen Z_`v' = (`v' - r(mean))/r(sd)
		}
		foreach v in rewardresp_b impulsive_b  {
			replace Z_`v' = - Z_`v'
		}
		egen bl_sc_b = rowtotal(Z_*)
		la var bl_sc_b "Baseline version of endline SC"
		drop Z_*
		
		* MENTAL HEALTH
		foreach v in depression_b distress_b {
			qui sum `v',d 
			gen Z_`v' = (`v' - r(mean))/r(sd)
		}
		egen bl_mh_b = rowtotal(Z_*)
		la var bl_mh_b "Baseline version of endline MH"
		drop Z_*
				
		* SUBABUSE
		foreach v in drinkboozeever_b grassever_b harddrugsever_b {
			qui sum `v',d 
			gen Z_`v' = (`v' - r(mean))/r(sd)
		}
		egen bl_sa_b = rowtotal(Z_*)
		la var bl_sa_b "Baseline version of endline SA"
		drop Z_*
	
	drop g12a_e-g12k_e
	
	save "$UY/data/STYL_Construction", replace
