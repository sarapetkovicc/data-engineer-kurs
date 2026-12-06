# Organizacija podataka - BrzaKorpa

Podaci su organizovani prema Medallion arhitekturi kroz tri šeme u katalogu workspace.

## 1. Raw šema - Bronze sloj

Raw šema služi za čuvanje izvornih podataka bez čišćenja.

U ovoj šemi imamo:
- Sirove podatke o dostavama
- Podatke o zonama dostave
- Podatke o kurirskim službama
- Dodatne tehničke kolone za praćenje porekla podataka

Ovi podaci sadrže duplikate, neispravne podatke i nedostajuće vrednosti.

## Refined šema - Silver sloj

Refined šema služi za čuvanje očišćenih i transformisanih podataka koji su pripremljeni za dalju analizu.

U ovoj šemi imamo:
- Očišćene podatk o dostavama
- Usklađene podatke o zonama dostava
- Podatke o kurirskim službama
- Izračunato trajanje dostave u minutima

Ovi podaci su prosli kroz provere kvaliteta.

## Modeled šema - Gold sloj

Modeled šema služi za čuvanje agregiranih podataka namenjenih poslovnoj analitici, izveštavanju..

U ovoj šemi imamo:
- Broj dostava po danu
- Ukupnu vrednost porudžbina po danu
- Broj dostava po regionu i kurirskoj službi
- Procenat zakasnelih dostava

Podaci su pripremljeni za odgovaranje na poslovna pitanja i praćenje poslovnih pokazatelja.

