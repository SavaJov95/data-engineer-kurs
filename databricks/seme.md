## Namena šema

U zadatku smo imali problematiku kreiranja ETL procesa kroz raw, refined i modeled šeme.

### Raw šema
Ovo je šema u kojem se podaci čuvaju u njihovom izvornom, sirovom stanju. Podaci se učitaju, i nad njima se ne vrše nikakve izmene, čišćenja, popravke. U slučaju da naiđemo na neki problem ili grešku u narednim slojevima, uvek možemo da se vratimo na ove početne podatke.  
U raw šemi očekujem izvorne podatke za februar 2024. godinu u kojoj ćemo imati tabele dostave, kurirske_sluzbe i zone_dostave.

### Refined šema
Pošto izvorni podaci obično sadrže dosta nepravilnosti u vidu duplikata, pogrešnih tipova podataka, null vrednosti, netačnih i nelogičnih vrednosti (npr. negativna cena), mi ih moramo očistiti kako ne bi negativno uticale na dalji proces obrade podataka a pogotovo na analizu spremnih podataka i njihovo izveštavanje. Sve te procese čišćenja podataka kao i standardizaciju radimo u okviru ove refined šeme. Takođe, ovde izostavljamo lične podatke kojima ne treba svako da ima pristup.    
U našem primeru očekujem prerađene podatke iz tabele dostave u raw šemi, uz izbačene duplikate redova, redove gde je kolona package_count 0, redove sa negativnom cenom, redove gde je delivery_distance 0 ili manje, ili veće od 100, redove gde je predaja pre preuzimanja, uz dodatak nove kolone trajanje_min koja predstavlja minute protekle od preuzimanja do predaje.
Što se tiče tabele zone_dostave, sve zone dostave treba staviti u jednu tabelu sa kolonama location_id, region i zone. Dok tabela kurirske_sluzbe bi bila jedna tabela sa kolonama courier_id, naziv i obecano_vreme_min.

### Modeled šema
Ova šema sadrži krajnje pripremljene podatke koje bi trebalo da daju odgovor na neka poslovna pitanja. Te podatke dalje koriste analitičari, koriste se za izradu izveštaja, dashboarda...  
U našem primeru očekujem tabele:
- **Dostave po danu** - tabela bi sadržala svaki dan, ukupno dostava, ukupnu vrednost isporučene robe i prosečnu vrednost isporuke i tako dala odgovor na pitanje koji dani u februaru su bili najprometniji, odakle mozemo mozda izvuci i neku pravilnost po pitanju dana u nedelji koji se ističu. Granularnost tabele je jedan red = jedan dan u mesecu.
- **Kasnjenja** - tabela koja sadrži grad, službu, prosečno trajanje dostave, procenat kasnih isporuka, prosečno pređenu distancu prilikom isporuke. Ova tabela bi nam dala odgovor o tome kakva je efikasnost svake službe u svakom regionu i potencijalnu zavisnost efikasnosti od distance predjene. Jedan red u tabeli bi označavao jednu službu i jedan region a to postižemo povezivanjem glavne tabele dostave sa tabelama kurirske_sluzbe i zone_dostave.