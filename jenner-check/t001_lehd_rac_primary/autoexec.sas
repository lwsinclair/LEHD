options obs=100;

/* Minimal stand-in for the $ctym15f. county-to-metro format that the
   Urban Institute StdLocal include provides in production. It maps the
   county FIPS codes used in the bundled sample to their 2015 CBSA codes
   so put(ucounty,$ctym15f.) resolves the same way it does upstream.
   47900 = Washington-Arlington-Alexandria, DC-VA-MD-WV metro area. */
proc format;
  value $ctym15f
    '11001' = '47900'
    '51013' = '47900'
    '24031' = '47900'
    '51840' = '49020';
run;
