/**************************************************************************
 Adapted from: prog/Read in LEHD tract files.sas  (DATA step wac_all_1)
 Library:  LEHD   Project: Urban-Greater DC   Author: L. Hendey

 Reads the LEHD Worker Area Characteristics (All Jobs) tract file. A small
 sample of the file is inlined as DATALINES so the bundle is self-contained;
 the $ctym15f. format (see autoexec.sas) stands in for the production
 library. The infile/input/length/label definitions, the
 metro15=put(ucounty,$ctym15f.) recode and the year/metro where-filter are
 exactly as written upstream. (A copy of the same sample is also kept at
 input/wac_all.csv for reference.)
**************************************************************************/

  data WORK.wac_all_1 (drop=ucounty where=( year > 2009 & metro15="47900"));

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
  cs02
  ;

  metro15=put(ucounty,$ctym15f.);
  county=ucounty;

  label

C000 ="Total jobs"
CA01 ="Number of jobs for workers age 29 or younger"
CA02 ="Number of jobs for workers age 30 to 54"
CA03 ="Number of jobs for workers age 55 or older"
CE01 ="Number of jobs with earnings $1250/month or less"
CE02 ="Number of jobs with earnings $1251/month to $3333/month"
CE03 ="Number of jobs with earnings greater than $3333/month"
CNS01 ="Number of jobs in NAICS sector 11 (Agriculture, Forestry, Fishing and Hunting)"
 CNS02 ="Number of jobs in NAICS sector 21 (Mining, Quarrying, and Oil and Gas Extraction)"
 CNS03 ="Number of jobs in NAICS sector 22 (Utilities)"
 CNS04 ="Number of jobs in NAICS sector 23 (Construction)"
 CNS05 ="Number of jobs in NAICS sector 31-33 (Manufacturing)"
 CNS06 ="Number of jobs in NAICS sector 42 (Wholesale Trade)"
 CNS07 ="Number of jobs in NAICS sector 44-45 (Retail Trade)"
 CNS08 ="Number of jobs in NAICS sector 48-49 (Transportation and Warehousing)"
 CNS09 ="Number of jobs in NAICS sector 51 (Information)"
 CNS10 ="Number of jobs in NAICS sector 52 (Finance and Insurance)"
 CNS11 ="Number of jobs in NAICS sector 53 (Real Estate and Rental and Leasing)"
 CNS12 ="Number of jobs in NAICS sector 54 (Professional, Scientific, and Technical Services)"
 CNS13 ="Number of jobs in NAICS sector 55 (Management of Companies and Enterprises)"
 CNS14 ="Number of jobs in NAICS sector 56 (Administrative and Support and Waste Management and Remediation Services)"
CNS15 ="Number of jobs in NAICS sector 61 (Educational Services)"
CNS16 ="Number of jobs in NAICS sector 62 (Health Care and Social Assistance)"
CNS17="Number of jobs in NAICS sector 71 (Arts, Entertainment, and Recreation)"
CNS18="Number of jobs in NAICS sector 72 (Accommodation and Food Services)"
CNS19="Number of jobs in NAICS sector 81 (Other Services [except Public Administration])"
CNS20="Number of jobs in NAICS sector 92 (Public Administration)"
CR01="Number of jobs for workers with Race: White, Alone"
CR02="Number of jobs for workers with Race: Black or African American Alone"
CR03="Number of jobs for workers with Race: American Indian or Alaska Native Alone"
CR04="Num Number of jobs for workers with Race: Asian Alone"
CR05="Num Number of jobs for workers with Race: Native Hawaiian or Other Pacific Islander Alone"
CR07="Number of jobs for workers with Race: Two or More Race Groups"
CT01="Number of jobs for workers with Ethnicity: Not Hispanic or Latino"
CT02="Number of jobs for workers with Ethnicity: Hispanic or Latino"
CD01="Number of jobs for workers age 30+ with Edu Attainment: Less than high school"
CD02="Number of jobs for workers age 30+ with Edu Attainment: High school or equivalent, no college"
CD03="Number of jobs for workers age 30+ with Edu Attainment: Some college or Associate degree"
CD04="Number of jobs for workers age 30+ with Edu Attainment: Bachelor's degree or advanced degree"
CS01="Number of jobs for workers with Sex: Male"
CS02="Number of jobs for workers with Sex: Female"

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
2017,11,District of Columbia,11001,District of Columbia,11001980000,Census Tract 9800,6100,1300,3500,1300,720,1780,3600,0,0,36,140,108,96,380,168,492,984,360,1800,108,312,396,768,252,624,528,216,3600,1920,48,504,36,132,5640,600,360,1080,2280,2380,3200,2900
2017,51,Virginia,51059,Fairfax County,51059451000,Census Tract 4510,4000,940,2240,820,470,1180,2350,0,0,21,106,71,65,247,112,318,636,235,1153,65,200,247,494,165,400,341,141,2350,1180,29,329,24,88,3650,350,235,682,1459,1624,2120,1880
2017,24,Maryland,24033,Prince Georges County,24033800100,Census Tract 8001,2500,620,1400,480,330,760,1410,0,0,13,69,45,40,155,71,202,393,148,725,40,126,155,310,102,250,214,90,1480,740,19,205,14,42,2300,200,155,430,915,1000,1300,1200
2009,11,District of Columbia,11001,District of Columbia,11001980000,Census Tract 9800,5700,1200,3320,1180,660,1660,3380,0,0,33,130,100,88,356,156,452,904,332,1664,100,288,360,712,232,576,488,200,3320,1760,44,464,32,124,5160,540,332,996,2092,2200,3000,2700
2017,51,Virginia,51840,Winchester city,51840000200,Census Tract 2,780,200,440,140,110,250,420,0,0,5,27,18,16,52,22,64,128,46,228,12,40,50,98,32,78,66,28,460,232,6,64,5,15,700,80,50,138,290,302,420,360
;
  run;

proc print data=WORK.wac_all_1 (obs=5) label;
  var year geo2010 ctyname metro15 c000 cns05 cns07 cns16;
run;

proc means data=WORK.wac_all_1 n sum mean maxdec=1;
  var c000 ca01 ca02 ca03;
run;
