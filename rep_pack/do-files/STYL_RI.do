**************************************************************************
* 			Title: STYL_ProbabilityWeighting
*			Output: This program replicates our randomization procedure to create
*			1000 new treatment status assignments
*			Date:  
*****************************************************************************/

////1. DIRECTORY INFORMATION ////

	//a. Path to change

		* Patryk
		gl UY "C:/Users/pperkowski/Dropbox/STYL DATA/STYL Data Posting - Final"
				
	//b. Set directory
	
		cd "$UY"
		clear all
		set maxvar 27000
		
		
////2. PRELIMINARY DATA CLEANING //// 

* Step 0a: Import therapy blocks data
	import excel using "data/STYL_RandomizationBlocks.xlsx", firstrow sheet("Therapy Blocks") clear
	rename Block tp_strata_date
	rename Winning winning
	rename Losing losing
	gen winning_1 = winning
	gen losing_1 = losing
	gen tp_date_temp = substr(tp_strata_date,1,9)
	qui replace tp_date_temp = substr(tp_strata_date,1,10) if  inlist(tp_strata_date, "12/10/2010 Redlight", "12/14/2010 Redlight","12/16/2010 Redlight")
	gen tp_date = subinstr(tp_date_temp," ","",.)
	drop tp_date_temp
	 
	tempfile cbt1
	save "`cbt1'"
	
*Step 0b: Import CG blocks data
	import excel using "data/STYL_RandomizationBlocks.xlsx", firstrow sheet("GrantBlocks") clear
	rename Phase phase
	rename Block cg_strata
	rename Winning winning
	rename Losing losing
	rename Neighborhood regneighborhood
	keep phase cg_strata winning losing total regneighborhood 

	tempfile cbt2
	save "`cbt2'"	

* Step 0c: Clean randomization block dates, save CBT-ready data
	use "data/STYL_Final", clear
	keep if round==1
	keep partid phase regneighborhood cashassonly tpassonly tpcashass tp_strata_date tp_strata cg_strata_date cg_strata
	gen tp_date_temp = substr(tp_strata_date,1,9)
	qui replace tp_date_temp = "1/19/2011" if inlist(partid, 57729444, 74298735) // Arbitrary
	qui replace tp_date_temp = substr(tp_strata_date,1,10) if  inlist(tp_strata_date, "12/10/2010 + Redlight1", "12/14/2010 + Redlight1","12/16/2010 + Redlight1")
	qui gen tp_date = subinstr(tp_date_temp," ","",.)
	drop tp_date_temp

	merge m:m tp_date using "`cbt1'", nogen
	drop tp_strata_date
	tempfile cbt_blocks
	save "`cbt_blocks'"
	*save "$UY/STYL Analysis/data/cbt_blocks", replace

////3. REDO RANDOMIZATION PROCEDURE ////

local reps 1000
forv z = 1/`reps' {
*** FIRST, RANDOMIZE INTO THERAPY GROUPS.
*   Participants came to do baseline survey (and got randomized for therapy) in an arbitrary way.
*   Therefore we don't randomize the date they arrive (block), but we randomize assignment to therapy or not
*   given that block.

	use "`cbt_blocks'", replace
	set seed `z'
	qui gen rand_tp = runiform()
	la var rand_tp "Random probability of winning therapy"
	qui gen rand_tp_order = runiform() 
	sort tp_date rand_tp_order
	drop rand_tp_order
	by tp_date: gen tp_order = _n 
	la var tp_order "Random order of drawing"

	*** WITH REPLACEMENT
	* For participants in therapy blocks where treatment was assigned with replacement,
	*   everyone within that block have the same likeliness of receiving treatment
	qui gen tp_prob = winning/(winning+losing) if replacement | tp_order==1
	la var tp_prob "Probability of being given therapy, given original block"
	qui gen tp = 1 if rand_tp<=tp_prob & replacement 
		qui replace tp = 0 if rand_tp>tp_prob & replacement 
		la var tp "Assignment to therapy"
	preserve
		keep if replacement
		keep partid phase tp_date regneighborhood tp 
		rename tp_date tp_strata
		tempfile t0
		save `t0'
	restore
	
	*** WITHOUT REPLACEMENT
	* For participants in therapy blocks where treatment was assigned without replacement,
	*   their probability of treatment depends on both (i) their order in drawing, and (2) what
	*   others did without them.

	levelsof tp_date if !replacement, local(dates) 
	local j = 0
	** loop through all blocks
	foreach date of local dates {
	local ++j
	local j_max `j'
	preserve
		keep if tp_date== "`date'"
	** loop through all people in that block
		qui sum tp_order 
		local max = r(max)
		forv i = 1/`max'{
			* therapy assignment
			qui replace tp = 1 if tp_order==`i' & rand_tp<=tp_prob 
			qui replace tp = 0 if tp_order==`i' & rand_tp>tp_prob 
			* update winning/losing count for person i
			qui replace winning = winning - 1 if tp[`i']==1 & tp_order== `i'
			qui replace losing = losing - 1 if tp[`i']==0 & tp_order== `i'
			* update winning/losing count for all in that block
			foreach q in winning losing {
				qui sum `q' if tp_order==`i'
				qui replace `q' = r(min) if tp_order>`i'
			}
			* updating tp assignment probability
			qui replace tp_prob = winning/(winning+losing) if  tp_order>`i'
		}
		
		*keep tp_date replacement partid tp_order tp_prob tp phase regneighborhood
		keep partid phase tp_date regneighborhood tp
		qui rename tp_date tp_strata
		tempfile t`j'
		save `t`j''		
	restore	
	}
	
	* Append
	use `t0', clear
	forv i = 1/`j_max' {
		append using `t`i''
	}
	duplicates drop partid, force
	
	* Correcting phase
	qui replace phase =1 if phase==. & partid>30519
	qui replace phase =2 if phase==. & partid<=30519
	
tempfile rand_tp
save `rand_tp'

*** SECOND, RANDOMIZE INTO CASH GROUPS.
*  	First we randomize participants into cash drawing blocks.
* 	Phase 1 was stratified by therapy treatment status. Phases 2 and 3 were not.
   
gen str12 cg_strata = ""
	** Phase 1 stratified by treatment/control
	qui replace cg_strata = "Morning" if phase==1 & tp
	qui replace cg_strata = "Afternoon" if phase==1 & !tp
	** Phase 2/3: randomized into blocks.
	* Randomly order by phase
	set seed `=`i'+1'
	qui gen cg_date_rand = runiform() if inlist(phase,0,2)
	sort phase regneighborhood cg_date_rand
	by phase regneighborhood: gen cg_order = _n if inlist(phase,0,2)
	* Place into strata 
	* Phase 2, Central Monrovia
	qui replace cg_strata = "9/7/2011" if phase==2 & regneighborhood == "Central Monrovia" & inrange(cg_order,1,45)
	qui replace cg_strata = "9/9/2011" if phase==2 & regneighborhood == "Central Monrovia" & inrange(cg_order,46,90)
	qui replace cg_strata = "9/12/2011" if phase==2 & regneighborhood == "Central Monrovia" & inrange(cg_order,91,135)
	qui replace cg_strata = "9/14/2011" if phase==2 & regneighborhood == "Central Monrovia" & inrange(cg_order,136,180)
	* Phase 2, Red Light 
	qui replace cg_strata = "8/29/2011" if phase==2 & regneighborhood == "Redlight" & inrange(cg_order,1,55)
	qui replace cg_strata = "8/31/2011" if phase==2 & regneighborhood == "Redlight" & inrange(cg_order,56,110)
	qui replace cg_strata = "9/2/2011" if phase==2 & regneighborhood == "Redlight" & inrange(cg_order,111,165)
	qui replace cg_strata = "9/5/2011" if phase==2 & regneighborhood == "Redlight" & inrange(cg_order,166,219)
	* Phase 3, New Kru/Logan
	qui replace cg_strata = "5/9/2012" if phase==0 & regneighborhood == "New Kru Town" & inrange(cg_order,1,56)
	qui replace cg_strata = "5/11/2012" if phase==0 & regneighborhood == "New Kru Town" & inrange(cg_order,57,112)
	qui replace cg_strata = "5/15/2012" if phase==0 & regneighborhood == "New Kru Town" & inrange(cg_order,113,168)
	qui replace cg_strata = "5/16/2012" if phase==0 & regneighborhood == "New Kru Town" & inrange(cg_order,169,224)
	qui replace cg_strata = "5/18/2012" if phase==0 & ( (regneighborhood == "New Kru Town" & inrange(cg_order,225,240)) | (regneighborhood == "Logan Twon" & inrange(cg_order,1,40))) 
	qui replace cg_strata = "5/21/2012" if phase==0 & regneighborhood == "Logan Twon" & inrange(cg_order,41,86)
	* Phase 3, Clara Town
	qui replace cg_strata = "5/24/2012" if phase==0 & regneighborhood == "Clara Town" & inrange(cg_order,1,58)
	qui replace cg_strata = "5/25/2012" if phase==0 & regneighborhood == "Clara Town" & inrange(cg_order,59,116)
	qui replace cg_strata = "5/28/2012" if phase==0 & regneighborhood == "Clara Town" & inrange(cg_order,117,176)
	drop cg_order

	
merge m:m cg_strata using "`cbt2'", nogen

	* In Phase 1, assignment to cash was stratified by therapy treatment status. # into treatment/control might vary, so we 
	* correct the total number of marbles in the bag.
	count if phase==1 & tp
	local n_tp = r(N)
	count if phase==1 & !tp
	local n_ctrl = r(N)
	qui replace total = `n_tp' if cg_strata == "Morning"
	qui replace total = `n_ctrl' if cg_strata == "Afternoon"
	foreach q in winning losing {
		qui replace `q' = (total+2)/2 if phase==1
	}
	qui gen cg_prob = winning/(winning+losing)
	
	* Order respondents for drawing without replacement
	qui gen rand_cg = runiform()
	la var rand_cg "Random probability of winning cash"
	qui gen rand_cg_order = runiform() 
	sort cg_strata rand_cg_order
	drop rand_cg_order
	by cg_strata: gen cg_order = _n 
	la var cg_order "Random order of drawing"
	qui gen cg = . 
	la var cg "Assignment to cash"
	
	* Randomize Cash 
	levelsof cg_strata, local(dates) 
	local j = 0
	** loop through all blocks
	foreach date of local dates {
	local ++j
	local j_max `j'
	preserve
		keep if cg_strata== "`date'"
	** loop through all people in that block
		qui sum cg_order 
		local max = r(max)
		forv i = 1/`max'{
			* therapy assignment
			qui replace cg = 1 if cg_order==`i' & rand_cg<=cg_prob 
			qui replace cg = 0 if cg_order==`i' & rand_cg>cg_prob 
			* update winning/losing count for person i
			qui replace winning = winning - 1 if cg[`i']==1 & cg_order== `i'
			qui replace losing = losing - 1 if cg[`i']==0 & cg_order== `i'
			* update winning/losing count for all in that block
			foreach q in winning losing {
				qui sum `q' if cg_order==`i'
				qui replace `q' = r(min) if cg_order>`i'
			}
			* updating tp assignment probability
			qui replace cg_prob = winning/(winning+losing) if  cg_order>`i'
		}
		
		keep partid phase cg_strata regneighborhood cg
		tempfile t`j'
		save `t`j''	
		
	restore	
	}

	use `t1', clear
	forv i = 2/`j_max' {
		append using `t`i''
	}
	
	tempfile rand_cg
	save `rand_cg'

	
	* Merge tp/cash assignments
	merge 1:1 partid using `rand_tp'
	
	qui gen t`z' = 1 if tp & !cg
	qui replace t`z' = 2 if !tp & cg
	qui replace t`z' = 3 if tp & cg
	qui replace t`z'= 4 if !tp & !cg
	la var t`z' "Treatment assignment, #`z'"
	
	label define tlabel 1 "Therapy only" 2 "Cash only" 3 "Both" 4 "Control"
	label values t`z' tlabel
	
	keep partid t`z'
	tempfile temp`z'
	save "`temp`z''"
	}
	
	use "`temp1'"
	forv z = 2/`reps' {
	merge 1:1 partid using "`temp`z''", nogen
	}

	save "$UY/data/STYL_Sim.dta", replace
