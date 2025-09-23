/***************************************************************************
*			Title: STYL Construction Files
*			Output: 
*			Date: 
****************************************************************************/
clear all
set maxvar 10000
////1. DIRECTORY INFORMATION ////

	//a. Path to change

		* Patryk
		gl UY "C:/Users/pperkowski/Dropbox/STYL DATA/STYL Data Posting - Final"

	//b. Set directory
		cd "$UY"

		gl strata "redlight_p1 redlight_p2 centralmonrovia_p2 redlight_p3 centralmonrovia_p3 claratown_p3 logantown_p3 newkrutown_p3 "
		gl endlines " p1_e3wks p1_e5m p1_e7m p1_e12m p1_e13m p2_e2wks p2_e2w2w p2_e12m p2_e13m p3_e2w p3_e5w p3_e12m p3_e13m"
		gl base "age_b livepartner_b mpartners_b hhunder15_b muslim_b faction_b rel_commanders_b school_b health_resc_b cashsum4w_b wealth_indexstd_b homeless_b  savstockp99_b loan50_b illicit7da_zero_b nonagwage7da_zero_b allbiz7da_zero_b nonaghigh7da_zero_b drugssellever_b drinkboozeself_b grassdailyuser_b harddrugsdailyuser_b steals_b  "
						
 
	 //// MERGE SDV DATA ///
	 
	 insheet using "$UY/data/SDV_Data.csv", clear names comma
	 sort partid p2_e2w2w p2_e13m p2_e12m p2_e2wks p1_e7m p1_e5m p1_e12m p1_e13m p3_e12m p3_e13m
	 gen sdv_conducted = 1
	 tempfile sdvdata
	 save "`sdvdata'"
	 
	 
	 use  "$UY/data/STYL_Construction", clear
	 sort partid p2_e2w2w p2_e13m p2_e12m p2_e2wks p1_e7m p1_e5m p1_e12m p1_e13m p3_e12m p3_e13m 
	 merge n:1 partid p2_e2w2w p2_e13m p2_e12m p2_e2wks p1_e7m p1_e5m p1_e12m p1_e13m p3_e12m p3_e13m using "`sdvdata'"
	 
	 gen validated = _merge == 3

	 drop _merge
	 
	 svyset, strata(strata) psu(partid)	
	 
	///Labeling SDV Variable///
	la var sdv_steal "SDV Steal"
	la var sdv_gambl "SDV Gamble"
	la var sdv_video "SDV Video"
	la var sdv_phone "SDV Phone"
	la var sdv_homeless "SDV Homeless"
	la var sdv_marij "SDV Marijuana"
  
  
  		// SDV construction //
		
		qui gen marij_sdv_e=.
		qui replace marij_sdv_e=0 if (druggrass7dx_e!=. | druggrassprev7dx_e!=. | druggrass7d_e!=. | druggrassprev7d_e!=.)
		qui replace marij_sdv_e=1 if (druggrass7dx_e>0 & druggrass7dx_e!=. | druggrassprev7dx_e>. & druggrassprev7dx_e!=. | druggrass7d_e>0 & druggrass7d_e!=. |  druggrassprev7d_e>0 & druggrassprev7d_e!=.)
		qui la var marij_sdv_e "Smoked marijuana in the past 2 weeks -- SDV comparison"
		
		qui gen gambl_sdv_e=.
		qui replace gambl_sdv_e=0 if (gamble7ddys_e!=. | gamble2wdys_e!=.)
		qui replace gambl_sdv_e=1 if (gamble7ddys_e>0 & gamble7ddys_e!=. | gamble2wdys_e>0 & gamble2wdys_e!=.)
		qui la var  gambl_sdv_e "Gambled in the past 2 weeks -- SDV comparison"
		
		qui gen steal_sdv_e=.
		qui replace steal_sdv_e=0 if (stealtakethings2w_e!=. | stealmistakecorr2w_e!=. | stealscrape2w_e!=. | stealtakethings4w_e!=. | stealmistakecorr4w_e!=. | stealscrape4w_e!=.)
		qui replace steal_sdv_e=1 if (stealtakethings2w_e==1 | stealmistakecorr2w_e==1 | stealscrape2w_e==1 | stealtakethings4w_e==1 | stealmistakecorr4w_e==1 | stealscrape4w_e==1)
		qui la var steal_sdv_e "Stole in the past 2 weeks -- SDV comparison"
		
		qui gen homeless_sdv_e=.
		qui replace homeless_sdv_e=0 if (sleepstreet2w_e==0 | sleepstreet4w_e==0)
		qui replace homeless_sdv_e=1 if (sleepstreet2w_e==1 | sleepstreet4w_e==1)
		qui la var homeless_sdv_e "Homeless in past 2 weeks -- SDV comparison"
		
		qui gen phone_sdv_e=.
		qui replace phone_sdv_e=0 if (phonecharge7dx_e!=. | phonecharge2wx_e!=.)
		qui replace phone_sdv_e=1 if (phonecharge7dx_e!=. & phonecharge7dx_e>0 | phonecharge2wx_e!=. & phonecharge2wx_e>0)
		qui la var phone_sdv_e "Charged phone in past 2 weeks -- SDV comparison"
		
		qui gen video_sdv_e=.
		qui replace video_sdv_e=0 if (videoclub7dx_e!=. | videoclub2wx_e!=.)
		qui replace video_sdv_e=1 if (videoclub7dx_e>0 & videoclub7dx_e!=. | videoclub2wx_e!=. & videoclub2wx_e>0)
		qui la var video_sdv_e "Went to video club in past 2 weeks -- SDV comparison"
		
 
		// Temporary construction //		
		
		qui la var inconsistent_game_realstd_b "Time inconsistency index (IBM)"		
		
		foreach x in redlight centralmonrovia {
			qui gen p2_e2w_`x' = p2_e2wks * `x'_p2
			qui gen p2_e2w2w_`x' = p2_e2w2w * `x'_p2
			qui gen p2_e12m_`x' = p2_e12m * `x'_p2
			qui gen p2_e13m_`x' = p2_e13m * `x'_p2
			
			foreach time in 2w 2w2w 12m 13m {
				la var p2_e`time'_`x' "`x', `time'"
				}
			}
		foreach x in claratown logantown newkrutown {
			qui gen p3_e2w_`x' = p3_e2w * `x'_p3
			qui gen p3_e5w_`x' = p3_e5w * `x'_p3
			qui gen p3_e12m_`x' = p3_e12m * `x'_p3
			qui gen p3_e13m_`x' = p3_e13m * `x'_p3
			
			foreach time in 2w 5w 12m 13m {
				la var p3_e`time'_`x' "`x', `time'"
				}
			}
 
	
		
	/// SDV Analysis ///
	replace sdv_gambl="" if sdv_gambl=="99-Missing"
	destring sdv_gambl, replace force

	replace sdv_video="" if sdv_video=="99-Missing"
	destring sdv_video, replace force

	// Generating Additive Indices //
	egen sensitive_sdv_e = rowtotal (steal_sdv_e marij_sdv_e homeless_sdv_e gambl_sdv_e), m
		la var sensitive_sdv_e "Survey measures: sensitive topics (0-4)"
	egen nonsensitive_sdv_e = rowtotal (video_sdv_e phone_sdv_e), m
		la var nonsensitive_sdv_e "Survey measures: non-sensitive topics (0-2)"
	egen all_sdv_e = rowtotal (steal_sdv_e marij_sdv_e homeless_sdv_e gambl_sdv_e video_sdv_e phone_sdv_e), m
		la var all_sdv_e "Survey measures: all topics (0-6)"
		
	egen sdv_sensitive = rowtotal (sdv_steal sdv_marij sdv_homeless sdv_gambl ), m
		la var sdv_sensitive "SDV measures: sensitive topics (0-4)"
	egen sdv_nonsensitive = rowtotal (sdv_video sdv_phone), m
		la var sdv_nonsensitive "SDV measures: non-sensitive topics (0-2)"
	egen sdv_all = rowtotal (sdv_steal sdv_marij sdv_homeless sdv_gambl sdv_video sdv_phone), m
		la var sdv_all "SDV measures: all topics (0-6)"


	//Subtract SDV from survey//
	gen steal_sdv_diff = steal_sdv_e - sdv_steal if (sdv_steal!=. & steal_sdv_e!=.)
		la var steal_sdv_diff "Stealing  -- Survey measure less SDV measure)"
	gen gambl_sdv_diff = gambl_sdv_e - sdv_gambl if (sdv_gambl!=. & gambl_sdv_e!=.)
		la var gambl_sdv_diff "Gambling  -- Survey measure less SDV measure)"
	gen video_sdv_diff = video_sdv_e - sdv_video if (sdv_video!=. & video_sdv_e!=.)
		la var video_sdv_diff "Video Club  -- Survey measure less SDV measure)"	
	gen phone_sdv_diff = phone_sdv_e - sdv_phone if (sdv_phone!=. & phone_sdv_e!=.)
		la var phone_sdv_diff "Phone Charging  -- Survey measure less SDV measure)"
	gen homeless_sdv_diff = homeless_sdv_e - sdv_homeless if (sdv_homeless!=. & homeless_sdv_e!=.)
		la var homeless_sdv_diff "Homelessness  -- Survey measure less SDV measure)"
	gen marij_sdv_diff = marij_sdv_e - sdv_marij if (sdv_marij!=. & marij_sdv_e!=.)
		la var marij_sdv_diff "Marijuana  -- Survey measure less SDV measure)"
	gen sensitive_sdv_diff = sensitive_sdv_e - sdv_sensitive if (sdv_sensitive!=. & sensitive_sdv_e!=.)	
		la var sensitive_sdv_diff "Sensitive topics -- Survey index less SDV index"
	gen nonsensitive_sdv_diff = nonsensitive_sdv_e - sdv_nonsensitive if (sdv_nonsensitive!=. & nonsensitive_sdv_e!=.)	
		la var nonsensitive_sdv_diff "Non-sensitive topics -- Survey index less SDV index"	
	gen all_sdv_diff = all_sdv_e - sdv_all if (sdv_all!=. & all_sdv_e!=.)	
		la var all_sdv_diff "All topics -- Survey index less SDV index"	

	// Misc for tables //	

	la var inconsistent_game_realstd_b "Time inconsistency index (IBM)"		
	global blocks "p1_e3wks p1_e12m p1_e13m p2_e2w_redlight p2_e2w2w_redlight p2_e12m_redlight p2_e13m_redlight p2_e2w_centralmonrovia p2_e2w2w_centralmonrovia p2_e12m_centralmonrovia p2_e13m_centralmonrovia p3_e2w_claratown p3_e5w_claratown p3_e12m_claratown p3_e13m_claratown p3_e2w_logantown p3_e5w_logantown p3_e12m_logantown p3_e13m_logantown p3_e2w_newkrutown p3_e5w_newkrutown p3_e12m_newkrutown"	
	
	
	tab enumerator, g(E_)
	gl enumerators "E_1 E_2 E_3 E_4 E_5 E_6 E_7 E_8"
	

	merge 1:1 partid phase round using "$UY/data/SDV_Assignments.dta", nogen
	replace sdv_conducted = 0 if sdv_conducted == . & sdv_assigned == 1
	replace sdv_assigned = 0 if sdv_assigned == .
	gen unfound_sdv = sdv_conducted == 0
	replace unfound_sdv = .  if sdv_assigned == 0

	tempfile STYLAnalysisSDV
	save "`STYLAnalysisSDV'"
	
	
	/* Merge codes about admission type */
	import excel using "$UY/data/SDV_EvidenceCodes.xlsx", sheet("SDV Clean Data") clear firstrow
		/* Generate round/phase for merging */
		gen phase = substr(round,2,1)
		qui replace phase = "0" if phase == "3"
		destring phase, replace
		
		qui replace round = substr(round,4,.)
		qui replace round = "1" if round == "2w"
		qui replace round = "2" if round == "2w2w"
		qui replace round = "3" if round == "5m"
		qui replace round = "4" if round == "7m"
		qui replace round = "5" if round == "12m"
		qui replace round = "6" if round == "13m"
		destring round, replace
		
		rename gamb_code gambl_code 

		
		tempfile evcodes
		save `evcodes', replace
		
	use "`STYLAnalysisSDV'", clear
	merge 1:1 partid round phase using `evcodes', nogen
	
	la var sdv_assigned "Assigned to validation"
	la var unfound_sdv "Unfound for validation"
	la var sdv_conducted "Conducted validation"
	la var sdv_enum "Enumerator"
	la var validated "Validated"
	
	drop   sdv_econactiv sdv_profits
	
	save "$UY/data/STYL_Final.dta", replace
