# Medallion arhitektura - BrzaKorpa
## 1. Bronze sloj 
Bronze sloj služi za učitavanje i čuvanje izvornih podataka bez njihovog čišćenja i transformacije. Bronze sloj treba da bude netaknut jer on predstavlja originalne podatke.

Podaci se preuzimaju iz volume-a workspace.source.sirovi_fajlovi

## Izvori podataka

- Dnevni CSV fajlovi sa podacima o dostavama
- JSON fajlovi sa zonama dostave
- CSV fajl sa dodatnim zonama dostave
- JSON fajl sa podacima o kurirskim službama

### Tabele

- workspace.source.dostave_bronze
Šifarnici:
- workspace.source.zone_dostave
- workspace.source.kurirske_sluzbe

### Dodatne kolone

Prilikom učitavanja podataka potrebno je dodati:

- izvorni_fajl - naziv fajla iz kog su podaci učitani
- ucitano_u - datum i vreme učitavanja podataka

Razlog dodavanja ovih kolona jeste lakše praćenje porekla podataka i pronalaženje gresaka.

## 2. Silver sloj 

Silver sloj nam služi za čišćenje, transformaciju i pripremu podataka za dalju analizu.

### Pravila za čišćenje

- Uklanjanje duplikata
- Uklanjanje dostava sa negativnom cenom dostave
- Uklanjanje dostava kod kojih je vreme prodaje pre vremena preuzimanja

### Transformacija podataka

Izračunavanje trajanje dostave u minutima i kreiranje kolone trajanje_min

### Tabele

- workspace.source.dostave_silver

## 3. Gold sloj

Gold sloj sadrži obrađene i agregirane podatke namenjene poslovnoj analizi, izveštavanju i kreiranju dashboarda.

### 3.1. Dostave po danu 

Tabela: workspace.source.dostave_po_danu

### Kolone

- dan - datum preuzimanja dostave
- broj_dostava - ukupan broj dostava u toku dana
- ukupna_vrednost - ukupna vrednost porudžbina u toku dana

### Poslovna pitanja

- Kojim danima je realizovan najveći broj dostava
- Kojim danima je ukupna vrednost porudžbina najveća
- Koji su najprometniji dani u nedelji

### Granularnost

Jedan red predstavlja jedan dan. Ova granularnost je izabrana zato što omogućava praćenje broja porudžbina i njihovu vrednost na dnevnom nivou. Tabela ima 31 red odnosno jedan red za svaki dan u mesecu januaru.

### Uticaj granularnosti na agregiranje i povezivanje

Broj dostava i ukupna vrednost porudžbina mogu se dodatno agregirati na nedeljnom, mesečnom ili godišnjem nivou ali nije moguće direktno analizirati pojedinačne dostave.

### 3.2 Dostave po regionu i kurirskoj službi

Tabela: workspace.source.dostave_po_regionu

### Kolone

- region - region iz kog je dostava preuzeta
- sluzba - naziv kurirske sluzbe
- broj_dostava - ukupan broj dostava
- prosecno_trajanje_min - prosečno trajanje dostava u minutima
- procenat_kasnih - procenat zakasnelih dostava

Dostava kasni pod uslovom da je njeno trajanje veće od obećanog vremena kurirske službe

### Poslovna pitanja

- Koja kurirska služba ima najveći procenat kašnjenja
- U kojim regionima dostave najvišse kasne
- Koliko prosečno traje dostava po regionu ili službi

### Granularnost

Jedan red predstavlja jednu kombinaciju regiona i kurirske službe. Ova granularnost je izabrana zato što omogućava poređenje kurirskih službi unutar istog regiona, kao i poređenje iste službe između različitih regiona. Tabela sadrži 10 redova.

### Uticaj granularnosti na agregiranje i povezivanje

Broj dostava se može dodatno agregirati na nivou regiona ili kurirske službe.

## 4. Provera kvaliteta podataka

Nakon formiranja silver sloja proveravamo:
- Broj duplikata
- Broj dostava sa negativnom cenom
- Broj dostava gde je predaja pre preuzimanja
Očekujemo nula neispravnih redova.

## 5. Zaključak

Medallion arhitektura omogućava orgnizaciju podataka kroz 3 sloja:

- Bronze - čuvanje sirovih podataka
- Silver - čišćenje i transformcija
- Gold - agregiranje podataka za poslovnu analizu

Odvajanjem slojeva omogućava se čuvanje originalnih podataka, kontrola kvaliteta, praćenje porekla podataka i jednostavnija analiza.






