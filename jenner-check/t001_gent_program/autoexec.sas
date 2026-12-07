options obs=100; /* cap input rows for the captured run */

/* small stand-in for the imported susceptibility table that Gent_Program.sas reads as work.import1 */
data work.import1;
  length org $ 24;
  label org='Organism' susceptible='Susceptible' intermediate='Intermediate' resistant='Resistant';
  input org $ susceptible intermediate resistant;
  datalines;
E_coli 1 0 0
E_coli 0 0 1
E_coli 1 0 0
E_coli 0 1 0
K_pneumoniae 1 0 0
K_pneumoniae 0 0 1
K_pneumoniae 0 0 1
P_aeruginosa 1 0 0
P_aeruginosa 0 1 0
P_aeruginosa 1 0 0
S_aureus 1 0 0
S_aureus 1 0 0
S_aureus 0 0 1
;
run;
