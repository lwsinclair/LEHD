/**************************************************************************
 Adapted from: prog/Read in LEHD tract files.sas  (DATA step rac_primary_1)
 Library:  LEHD   Project: Urban-Greater DC   Author: L. Hendey

 Reads the LEHD Residence Area Characteristics (Primary Jobs) tract file.
 A small sample of the file is inlined as DATALINES so the bundle is
 self-contained; the $ctym15f. format (see autoexec.sas) stands in for
 the production library. The infile/input/length/label definitions, the
 metro15=put(ucounty,$ctym15f.) recode and the year/metro where-filter
 are exactly as written upstream. (A copy of the same sample is also kept
 at input/rac_primary.csv for reference.)
**************************************************************************/

  data WORK.rac_primary_1 (drop=ucounty where=( year > 2009 & metro15="47900"))   ;

infile datalines delimiter = ',' MISSOVER DSD lrecl=32767 ;

length stname ctyname $25. trctname $35. geo2010 $11. ucounty county metro15 $5. st $2.  ;
  input
  year
  st $
  stname $
  ucounty $
  ctyname $
  geo2010 $
  trctname $
  c000
  ca01
  ca02
  ca03
  ce01
  ce02
  ce03
  cns01
  cns02
  cns03
  cns04
  cns05
  cns06
  cns07
  cns08
  cns09
  cns10
  cns11
  cns12
  cns13
  cns14
  cns15
  cns16
  cns17
  cns18
  cns19
  cns20
  cr01
  cr02
  cr03
  cr04
  cr05
  cr07
  ct01
  ct02
  cd01
  cd02
  cd03
  cd04
  cs01
  cs02;

  metro15=put(ucounty,$ctym15f.);
  county=ucounty;

  label

C000 ="Total primary jobs"
CA01 ="Number of primary jobs for workers age 29 or younger"
CA02 ="Number of primary jobs for workers age 30 to 54"
CA03 ="Number of primary jobs for workers age 55 or older"
CE01 ="Number of primary jobs with earnings $1250/month or less"
CE02 ="Number of primary jobs with earnings $1251/month to $3333/month"
CE03 ="Number of primary jobs with earnings greater than $3333/month"
CNS01 ="Number of primary jobs in NAICS sector 11 (Agriculture, Forestry, Fishing and Hunting)"
 CNS02 ="Number of primary jobs in NAICS sector 21 (Mining, Quarrying, and Oil and Gas Extraction)"
 CNS03 ="Number of primary jobs in NAICS sector 22 (Utilities)"
 CNS04 ="Number of primary jobs in NAICS sector 23 (Construction)"
 CNS05 ="Number of primary jobs in NAICS sector 31-33 (Manufacturing)"
 CNS06 ="Number of primary jobs in NAICS sector 42 (Wholesale Trade)"
 CNS07 ="Number of primary jobs in NAICS sector 44-45 (Retail Trade)"
 CNS08 ="Number of primary jobs in NAICS sector 48-49 (Transportation and Warehousing)"
 CNS09 ="Number of primary jobs in NAICS sector 51 (Information)"
 CNS10 ="Number of primary jobs in NAICS sector 52 (Finance and Insurance)"
 CNS11 ="Number of primary jobs in NAICS sector 53 (Real Estate and Rental and Leasing)"
 CNS12 ="Number of primary jobs in NAICS sector 54 (Professional, Scientific, and Technical Services)"
 CNS13 ="Number of primary jobs in NAICS sector 55 (Management of Companies and Enterprises)"
 CNS14 ="Number of primary jobs in NAICS sector 56 (Administrative and Support and Waste Management and Remediation Services)"
CNS15 ="Number of primary jobs in NAICS sector 61 (Educational Services)"
CNS16 ="Number of primary jobs in NAICS sector 62 (Health Care and Social Assistance)"
CNS17="Number of primary jobs in NAICS sector 71 (Arts, Entertainment, and Recreation)"
CNS18="Number of primary jobs in NAICS sector 72 (Accommodation and Food Services)"
CNS19="Number of primary jobs in NAICS sector 81 (Other Services [except Public Administration])"
CNS20="Number of primary jobs in NAICS sector 92 (Public Administration)"
CR01="Number of primary jobs for workers with Race: White, Alone"
CR02="Number of primary jobs for workers with Race: Black or African American Alone"
CR03="Number of primary jobs for workers with Race: American Indian or Alaska Native Alone"
CR04="Num Number of primary jobs for workers with Race: Asian Alone"
CR05="Num Number of primary jobs for workers with Race: Native Hawaiian or Other Pacific Islander Alone"
CR07="Number of primary jobs for workers with Race: Two or More Race Groups"
CT01="Number of primary jobs for workers with Ethnicity: Not Hispanic or Latino"
CT02="Number of primary jobs for workers with Ethnicity: Hispanic or Latino"
CD01="Number of primary jobs for workers age 30+ with Edu Attainment: Less than high school"
CD02="Number of primary jobs for workers age 30+ with Edu Attainment: High school or equivalent, no college"
CD03="Number of primary jobs for workers age 30+ with Edu Attainment: Some college or Associate degree"
CD04="Number of primary jobs for workers age 30+ with Edu Attainment: Bachelor's degree or advanced degree"
CS01="Number of primary jobs for workers with Sex: Male"
CS02="Number of primary jobs for workers with Sex: Female"
ctyname="County name"
geo2010="Full census tract ID (2010): ssccctttttt"
county="Regional county (2017)"
metro15="Metropolitan statistical area (2015 definition)"
st="State FIPS"
stname="State name"
trctname="Census tract name"
year="Year"
;
datalines;
2017,11,District of Columbia,11001,District of Columbia,11001000100,Census Tract 1,1200,300,650,250,200,400,600,0,0,5,40,20,15,80,30,90,120,60,210,15,70,55,140,45,110,90,40,700,350,5,90,5,50,1050,150,80,200,400,520,610,590
2017,51,Virginia,51013,Arlington County,51013100100,Census Tract 1001,980,260,520,200,160,330,490,0,0,3,30,15,12,60,25,75,100,50,180,10,55,40,110,35,85,70,30,560,280,4,80,3,53,860,120,60,160,330,430,500,480
2017,24,Maryland,24031,Montgomery County,24031700101,Census Tract 7001.01,1450,360,790,300,250,500,700,1,0,6,55,30,20,100,40,110,150,75,260,20,85,65,170,55,135,105,50,820,430,8,120,7,65,1280,170,95,240,490,625,730,720
2008,11,District of Columbia,11001,District of Columbia,11001000100,Census Tract 1,900,220,480,200,150,300,450,0,0,4,30,15,10,60,20,70,90,45,160,10,50,35,100,30,80,60,25,520,260,4,70,3,43,790,110,55,140,310,395,455,445
2017,51,Virginia,51840,Winchester city,51840000100,Census Tract 1,420,110,230,80,90,160,170,0,0,2,18,9,7,28,12,33,42,22,72,5,24,18,48,16,38,30,14,300,90,3,18,2,7,380,40,28,72,138,182,212,208
;
  run;

proc print data=WORK.rac_primary_1 (obs=5) label;
  var year geo2010 ctyname metro15 c000 ce01 ce02 ce03;
run;

proc freq data=WORK.rac_primary_1;
  tables year;
run;
