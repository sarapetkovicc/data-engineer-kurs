# Domaci 18.1
## 1.3 Severity
# Da li je test prošao ili dobio WARN? 
- Dobio je WARN zato sto u podacima imamo vrednost 3 za payment_type a mi smo je uklonili sa liste dozvoljenih vrednosti
# Da li je dbt nastavio izvršavanje? 
- Da zato sto smo severity podesen na WARN pa su ostali testovi prosli
#  Koja je razlika u ponašanju kada se ukloni severity: warn? 
- Test bi dobio status fail a ne warn i ostali testovi ne bi bili izvrseni 

## 2.3 Promenljiva na nivou projekta
# Objasniti da li je promena uticala na vrednost zapisanu u dbt_project.yml. 
- Ne, vrednost u dbt_projects.yml ostala je na 500 a vrednost 1000 koriscena je samo u toku pokretanja modela sa argumentom --vars
