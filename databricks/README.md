## Planiranje Medallion arhitekture

Medallion je arhitektura podataka koja podrazumeva kreiranje bronze, silver i gold slojeva, gde će svaki sloj predstavljati po jednu fazu u samom toku podataka.  
U nastavku ću opisati kako je izgledalo planiranje ove arhitekture kod obrade podataka na svom mini projektu - obrada podataka za sistem dostave BrzaKorpa. Na raspolaganju imamo podatke o dostavama (glavna tabela dostave), kao i podatke o kurirskim sluzbama i zonama/regionima dostave. Rad sa podacima je vršen na Databricks platformi, u notebooku. Korišćeni su Pyspark i Spark SQL.

### Bronze sloj
Ovo je sloj u kojem se podaci čuvaju u njihovom izvornom, sirovom stanju. Podaci se učitaju, i nad njima se ne vrše nikakve izmene, čišćenja, popravke. U slučaju da naiđemo na neki problem ili grešku u narednim slojevima, uvek možemo da se vratimo na bronze sloj.  
U našem primeru izvorni podaci se nalaze u okviru foldera u našem volume-u. U šemi bronze kreiramo tabelu dostave, i vršimo učitavanje dnevnih fajlova (csv format) o dostavama za januar, kojih ima koliko i dana u januaru, 31 ukupno. Pored svih kolona iz fajlova, naš bronzani sloj treba obogatiti metapodacima o nazivu fajla iz kog je red učitan i o vremenu kad je red učitan. Ove podatke u daljem procesu ne menjamo.

### Silver sloj
Pošto izvorni podaci obično sadrže dosta nepravilnosti u vidu duplikata, pogrešnih tipova podataka, null vrednosti, netačnih i nelogičnih vrednosti (npr. negativna cena), mi ih moramo očistiti kako ne bi negativno uticale na dalji proces obrade podataka a pogotovo na analizu spremnih podataka i njihovo izveštavanje. Sve te procese čišćenja podataka kao i standardizaciju radimo u silver sloju. Takođe, ovde izostavljamo lične podatke kojima ne treba svako da ima pristup.    
U svom primeru sam u bronze sloju zatekao nekoliko problema: dupli redovi, negativna cena dostave, redovi koji imaju nelogičnosti (predaja artikla se desila pre preuzimanja istog), te sam morao da rešim te manjkavosti. Na kraju treba obogatiti silver sloj za još jednu kolonu koja nam govori koliko je svaka dostava trajala u minutima a koja će nam trebati za dalju analizu.

### Gold sloj
Gold sloj sadrži krajnje pripremljene podatke koje bi trebalo da daju odgovor na neka poslovna pitanja. Te podatke dalje koriste analitičari, koriste se za izradu izveštaja, dashboarda...  
Naši podaci imaju mogućnosti da odgovore na više poslovnih pitanja ali neke od predloga bi bile:
- **Dostave po danu** - tabela bi sadržala svaki dan, ukupno dostava, ukupnu vrednost isporučene robe i prosečnu vrednost isporuke i tako dala odgovor na pitanje koji dani u januaru su bili najprometniji, odakle mozemo mozda izvuci i neku pravilnost po pitanju dana u nedelji koji se ističu ili pak dani koji su vezani za neke praznike možda. Granularnost tabele je jedan red = jedan dan u mesecu.
- **Dostave po gradu i službi** - tabela koja sadrži grad, službu, prosečno trajanje dostave, procenat kasnih isporuka, prosečno pređenu distancu prilikom isporuke. Ova tabela bi nam dala odgovor o tome kakva je efikasnost svake službe u svakom regionu i potencijalnu zavisnost efikasnosti od distance predjene. Jedan red u tabeli bi označavao jednu službu i jedan region a to postižemo povezivanjem glavne tabele dostave sa tabelama kurirske_sluzbe i zone_dostave.