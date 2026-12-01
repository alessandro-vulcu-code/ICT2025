#set document(title: "Digital Forensics and Biometrics - Prima parte")
#set page(
  paper: "a4",
  margin: (x: 18mm, top: 16mm, bottom: 17mm),
  numbering: "1",
  number-align: right,
)
#set text(font: "Liberation Sans", size: 11pt, lang: "it", fill: black)
#set par(leading: 0.66em, spacing: 0.98em)
#set list(spacing: 0.42em, indent: 0em, body-indent: 0.6em)
#set heading(numbering: none)
#show heading.where(level: 1): set text(size: 21pt)
#show heading.where(level: 2): set text(size: 13.5pt)
#show heading.where(level: 3): set text(size: 11pt)
#show math.equation.where(block: true): set block(above: 0.7em, below: 0.75em)

#let pale = rgb("#eaf2fe")
#let border = rgb("#bccfea")
#let blue = rgb("#4472a8")

#let gridtable(cols, heads, ..cells) = block(
  width: 100%,
  inset: (top: 2pt, bottom: 2pt),
  table(
    columns: cols,
    stroke: (x, y) => (bottom: 0.5pt + border),
    fill: (x, y) => if y == 0 { pale },
    inset: (x: 7pt, y: 5pt),
    table.header(..heads.map(h => strong(h))),
    ..cells.pos().map(cell => table.cell(breakable: false, cell)),
  ),
)

#let flow(..items) = {
  let steps = items.pos()
  let cols = range(2 * steps.len() - 1).map(i => if calc.even(i) { 1fr } else { 15pt })
  let cells = steps.enumerate().map(((i, step)) => {
    let node = block(
      width: 100%, height: 34pt, radius: 3pt, inset: 3pt, fill: pale,
      align(center + horizon, text(size: 10pt, weight: "semibold", step)),
    )
    if i == 0 { (node,) } else { (align(center + horizon, [→]), node) }
  }).flatten()
  block(width: 100%, breakable: false, grid(columns: cols, align: horizon, ..cells))
}

#let callout(body) = block(
  width: 100%, breakable: false, fill: pale, radius: 3pt, inset: (x: 9pt, y: 7pt), body,
)

#let plate(asset, caption, width: 100%, height: auto) = block(
  width: 100%, breakable: false,
  align(center)[
    #image(asset, width: width, height: height, fit: "contain", alt: caption)
    #v(3pt, weak: true)
    #text(size: 9pt, caption)
  ],
)

#let lesson(n, title) = {
  pagebreak(weak: true)
  block(
    width: 100%, sticky: true, below: 12pt,
    stack(
      dir: ttb, spacing: 5pt,
      text(size: 10pt, weight: "semibold", [LEZIONE #n]),
      heading(level: 1, title),
      line(length: 100%, stroke: 0.65pt + border),
    ),
  )
}

#let page-of(target) = context counter(page).at(target).first()

#v(13mm)
#text(size: 11pt, weight: "semibold")[PRIMA PARTE · GUIDA PER L’ESAME]
#v(5pt)
#text(size: 31pt, weight: "bold")[Digital Forensics and Biometrics]
#v(11pt)
#callout[*Formato dell’esame* · 15 domande a scelta multipla e 2 esercizi o domande aperte · venerdì 11 dicembre 2026]
#v(10pt)

#gridtable((0.7fr, 2.85fr, 0.45fr), ([Lezione], [Argomento], [Pag.]),
  [1], [#link(<l1>)[Introduzione, prove digitali e ISO/IEC 27037]], page-of(<l1>),
  [2], [#link(<l2>)[Acquisizione e conservazione delle prove digitali]], page-of(<l2>),
  [3], [#link(<l3>)[Analisi forense di dischi e dispositivi mobili]], page-of(<l3>),
  [4], [#link(<l4>)[Acquisizione mobile e introduzione all’analisi di rete]], page-of(<l4>),
  [5], [#link(<l5>)[Catture di rete, router, log dei server e IDS]], page-of(<l5>),
  [6], [#link(<l6>)[Traceback e fusione delle evidenze]], page-of(<l6>),
  [8], [#link(<l8>)[Esercizi su Dempster–Shafer e prove multimediali]], page-of(<l8>),
  [9], [#link(<l9>)[Analisi forense delle fotocamere e tracce di acquisizione]], page-of(<l9>),
  [10], [#link(<l10>)[Acquisizione e analisi forense di immagini e audio]], page-of(<l10>),
  [11], [#link(<l11>)[Miglioramento dei contenuti multimediali e relazione forense]], page-of(<l11>),
  [12], [#link(<l12>)[Integrità multimediale, watermarking e occultamento dei dati]], page-of(<l12>),
  [13], [#link(<l13>)[Social media, IoT e rilevamento delle anomalie]], page-of(<l13>),
  [Esercizi], [#link(<lof>)[LOF e Isolation Forest] · #link(<recall>)[Ripasso e domande aperte]], [#page-of(<lof>)–#page-of(<recall>)],
)

Quando ti eserciti con una domanda aperta, spiega che cosa misura il metodo e come ne interpreteresti il risultato. Nei calcoli, mantieni la precisione fino al risultato finale.

#text(size: 9pt)[La guida segue gli appunti della prima parte e le figure delle lezioni. Gli esercizi svolti si basano anche sulla dispensa del corso.]

#lesson(1, [Introduzione all’informatica forense e alla biometria]) <l1>

== Prove digitali

La sicurezza mira a proteggere un sistema. L’informatica forense usa le tracce rimaste dopo un evento per ricostruire che cosa è successo. Conserva le tracce prima di interpretarle e indica quali sostengono ogni conclusione.

#flow([Che cosa è successo?], [Dove e quando?], [Come e perché?], [Chi era coinvolto?])

Una traccia può indicare un dispositivo, un account o un indirizzo di rete. Per collegarla a una persona servono altre prove. Un confronto biometrico può usare entrambi i tipi di tratti qui sotto. La sua forza dipende dalla qualità dell’acquisizione e dalle condizioni del confronto.

- I tratti *fisiologici* includono impronte digitali, volto e iride.
- I tratti *comportamentali* includono l’andatura e la dinamica di digitazione.

Un confronto forense può associare la traccia a una persona (*individualizzazione*), escludere un candidato o dare un esito inconcludente se la traccia è insufficiente.

- Una *falsa corrispondenza* (*false match*) collega osservazioni di persone diverse. Nel controllo degli accessi può far entrare un utente non autorizzato.
- Si ha una *mancata corrispondenza* (*false non-match*) quando due osservazioni della stessa persona non vengono associate. Una ricerca può considerare più candidati plausibili per ridurre questi casi.

== ISO/IEC 27037:2012

#flow([Identifica], [Raccogli], [Acquisisci], [Preserva sempre])

Identificata una possibile fonte, l’operatore può prendere in custodia il dispositivo o acquisirne i dati sul posto. La scelta conta per un telefono o un router acceso, perché spegnerlo può eliminare tracce disponibili durante l’acquisizione a sistema attivo. Registrazione, custodia, imballaggio e trasporto concorrono alla conservazione.

#gridtable((1.1fr, 2.9fr), ([Requisito], [Che cosa verificare]),
  [Pertinenza], [Rilevanza per l’indagine.],
  [Affidabilità], [Prova attendibile e procedura documentata.],
  [Adeguatezza], [Metodo, perimetro e quantità di dati adeguati al caso.],
  [Verificabilità], [Un altro operatore può valutare il lavoro svolto.],
  [Ripetibilità], [Risultati coerenti con lo stesso metodo, gli stessi strumenti e le stesse condizioni.],
  [Riproducibilità], [Risultati coerenti anche al variare di strumenti o condizioni.],
  [Giustificabilità], [Spiegare perché il metodo scelto era il migliore tra quelli praticabili.],
)

La ISO/IEC 27037 riguarda la gestione e la conservazione delle prove. Altre norme coprono fasi diverse del lavoro.

- La 27041 riguarda l’idoneità dei metodi, la 27042 l’analisi e l’interpretazione, la 27043 i processi investigativi.
- La 17020 riguarda gli organismi di ispezione, la 17025 la competenza dei laboratori.

#lesson(2, [Acquisizione e conservazione delle prove digitali]) <l2>

== Ruoli nella gestione delle prove

#gridtable((0.8fr, 3.2fr), ([Ruolo], [Responsabilità principale]),
  [IRS], [L’Incident Response Specialist contiene i danni, avvisa le autorità e documenta la risposta.],
  [DEFR], [Il Digital Evidence First Responder è autorizzato a mettere in sicurezza la scena, identificare le prove e raccoglierle o acquisirle.],
  [DES], [Il Digital Evidence Specialist assiste nell’acquisizione o nell’esame.],
  [FLM], [Il Forensic Laboratory Manager supervisiona le attività di laboratorio e la gestione delle prove.],
)

== Identificazione, raccolta e acquisizione

Stabilisci che cosa sei autorizzato a raccogliere. Documenta i dispositivi nello stato in cui li trovi, compresi schermi, cavi e identificativi.

- La *raccolta* consiste nel prendere in custodia un dispositivo.
- L’*acquisizione* consiste nel copiarne i dati.
- La *conservazione* protegge la fonte e le copie in tutte le fasi.

#plate("Lesson 2/Pics/lecture02-slides-p15-identification-decisions.png", "La procedura dipende dalla scelta tra raccolta del dispositivo e acquisizione dei dati, e dallo stato di accensione.", width: 88%, height: 54mm)

#gridtable((1fr, 3fr), ([Situazione], [Decisione]),
  [Acceso o sbloccato], [Verifica la cifratura e acquisisci i dati volatili rilevanti prima di cambiare lo stato di alimentazione. Documenta le scritture inevitabili.],
  [Spento], [Etichetta e imballa il dispositivo, annota gli identificativi e lascialo spento fino all’acquisizione controllata.],
  [Servizio critico], [Valuta un’acquisizione a sistema attivo. Un’acquisizione parziale può limitare la quantità di dati raccolti.],
)

Dopo aver acquisito i dati volatili rilevanti, decidi come spegnere il dispositivo. Lo spegnimento normale può scrivere sul supporto. Togliere corrente di colpo può far perdere lo stato volatile o danneggiare dati ancora in scrittura. Annota la scelta e il motivo.

== Ordine di volatilità

#flow([Registri e cache], [RAM], [Stato di rete e periferiche], [Dati transitori su disco], [Dati volatili remoti])

L’ordine di volatilità dipende da quali dati il sistema rischia di perdere per primi. Messa al sicuro la parte transitoria rilevante, l’operatore può acquisire il contenuto del supporto necessario al caso.

== Immagini forensi

- Un’*immagine bit per bit* può conservare lo slack e i byte non allocati che la copia logica dei file di solito lascia fuori. Salvala in un file o contenitore, per esempio raw, E01 o AFF.
- Un *clone* viene scritto direttamente su un altro disco.
- `dd` può produrre una copia raw. `dcfldd` può anche calcolare gli hash e suddividere l’output.

== Acquisizione di contenuti online

- Acquisisci il post disponibile e documenta come appare. Potrebbe scomparire prima che la piattaforma fornisca i propri dati.
- Annota computer, operatore, rete, orario e metodo usati per l’acquisizione.
- Uno screenshot documenta ciò che era visibile. Per stabilire l’autore possono servire i dati della piattaforma o altre prove.

== Integrità e catena di custodia

#flow([Acquisisci e calcola l’hash], [Proteggi la copia master], [Verifica la copia di lavoro], [Analizza e documenta])

Una funzione hash ricava dai byte un digest di lunghezza fissa. La corrispondenza con un riferimento fidato sostiene l’integrità. Origine e paternità dipendono da altre prove. Per MD5 (128 bit) e SHA-1 (160 bit) sono state dimostrate collisioni. SHA-256 produce un digest di 256 bit.

- Nella *preimmagine*, cerca un input che produca un digest dato.
- Nella *seconda preimmagine*, parti da un input e cercane un altro con lo stesso digest.
- Nella *collisione*, cerca due input qualsiasi, distinti, con lo stesso digest.

Usa l’identificativo della prova per collegare al registro di custodia l’originale e le copie. Indica chi ha fatto cosa, dove, quando e perché. Registra accessi, trasferimenti, strumenti e verifiche d’integrità.

#lesson(3, [Analisi forense di dischi e dispositivi mobili]) <l3>

== Spazio di memoria sul dispositivo

#gridtable((1fr, 3fr), ([Spazio], [Significato]),
  [Allocato], [Assegnato a un file, un programma o ai metadati del file system.],
  [Non allocato], [Disponibile per una nuova allocazione. Può contenere dati cancellati.],
  [Slack del file], [Byte inutilizzati dopo la fine logica del file, entro lo spazio che gli è assegnato.],
)

Il settore è un’unità di indirizzamento del disco. Il cluster è l’unità di allocazione del file system e può raggruppare più settori.

- Un file di 9 KB su un disco con cluster di 4 KB richiede $ceil(9 / 4) = 3$ cluster. Occupano 12 KB in tutto, quindi l’ultimo cluster ha 3 KB di slack.
- Se il file riusa lo spazio di un precedente file di 12 KB, parte o tutti quei 3 KB possono ancora contenere i dati precedenti.

#plate("Lesson 3/Pics/lecture03-p07-file-slack.png", "Lo slack si trova nell’ultima unità di allocazione del file.", width: 62%, height: 25mm)

La cancellazione di un file di solito ne rimuove il riferimento nel file system e libera lo spazio per il riuso. I byte possono restare finché non vengono sovrascritti o, su un SSD, scartati e cancellati dal controller.

La *G-list* del disco registra i difetti comparsi durante l’uso. Dai settori interessati il recupero può fallire.

== Unità a stato solido

#flow([Elimina il file], [TRIM segnala i blocchi liberi], [Garbage collection], [Blocchi recuperati])

L’host può usare TRIM o SCSI UNMAP per segnalare intervalli di indirizzi logici inutilizzati. Il controller dell’SSD decide quando recuperare la memoria flash sottostante, la cui mappatura fisica cambia anche con il *wear leveling*. La *garbage collection* avviene nel dispositivo e può continuare dopo l’accensione anche se le scritture dell’host sono bloccate.

Dopo TRIM, letture ripetute della stessa posizione possono dare esiti diversi.

- Il valore restituito può variare.
- Con DRAT (*Deterministic Read After TRIM*) il valore resta coerente.
- Con DZAT (*Deterministic Zero After TRIM*) il dispositivo restituisce zeri.

Un valore coerente dice poco sulla sopravvivenza dei byte originali. SLC, MLC, TLC e QLC memorizzano in genere 1, 2, 3 e 4 bit per cella, rispettivamente.

Il passaggio di TRIM dipende dalla catena di archiviazione. Alcuni bridge USB lo inoltrano. Il collegamento USB da solo offre quindi poche garanzie sulla conservazione dei dati scartati.

== Data carving e cifratura

Foremost, Scalpel e PhotoRec possono recuperare file da sequenze di byte e dalla loro struttura quando mancano gli indici del file system.

#block(breakable: false)[
  - Un JPEG inizia di solito con `FF D8` e termina con `FF D9`. Un PDF usa `%PDF` e `%%EOF`.
  - La frammentazione o l’assenza di delimitatori può interrompere il recupero. Una firma JPEG può appartenere a una miniatura incorporata.
]

Nell’esempio di Foremost, dividi l’offset in byte riportato nel log per la dimensione del blocco. Ottieni $312832 / 512 = 611$, anche se il nome del file suggerisce 621. L’intestazione all’offset indicato è compatibile con l’inizio di un JPEG. Per capire se l’immagine è completa, verifica i dati successivi.

#plate("Lesson 3/Pics/lecture03-p18-foremost-audit.png", "Log di Foremost. L’annotazione originale con 621 × 512 è errata. L’offset 312832 corrisponde al blocco 611, con 512 byte per blocco.", width: 92%, height: 52mm)

#plate("Lesson 3/Pics/lecture03-p18-jpeg-hexdump.png", "All’offset 0x4C600 (312832), FF D8 e JFIF indicano un possibile inizio di JPEG.", width: 90%, height: 32mm)

Se il supporto cifrato è già sbloccato, valuta l’acquisizione a sistema attivo prima di cambiare lo stato di alimentazione. Con BitLocker, un TPM può proteggere l’uso delle chiavi e verificare le misure di avvio.

== Dispositivi mobili

- L’*IMEI* identifica il dispositivo. Le sue 15 cifre comprendono un Type Allocation Code (TAC) di 8 cifre, un numero di serie di 6 cifre e una cifra di controllo.
- L’*ICCID* (Integrated Circuit Card Identification) identifica la SIM.

Se il telefono è acceso, documenta lo stato visibile e confronta l’orologio con un riferimento per tenere conto dello scarto nella cronologia. L’isolamento può scaricare la batteria e lo spegnimento può bloccare il dispositivo. Lascia spento un telefono che trovi già spento.

#lesson(4, [Acquisizione mobile e introduzione all’analisi forense di rete]) <l4>

== Acquisizione da dispositivi mobili

#gridtable((0.9fr, 2.1fr, 1.6fr), ([Livello], [Risultato tipico], [Limite principale]),
  [Manuale], [Schermo, impostazioni visibili e stato delle app.], [Parziale e transitorio.],
  [Logica], [Backup o esportazione supportata.], [Può omettere dati protetti delle app.],
  [File system], [Directory, database e contenitori delle app.], [Permessi e cifratura.],
  [Fisica], [Dati grezzi della memoria.], [I dati possono rimanere cifrati.],
)

- Le sandbox di Android e i contenitori delle app iOS possono limitare l’accesso a database e log. Su iOS contano anche portachiavi (*keychain*), impostazioni di backup e abbinamento (*pairing*).
- Il blocco del dispositivo protegge il telefono. PIN e PUK proteggono la SIM.
- Confronta posizione e orario con altre fonti. I dati EXIF possono cambiare e i registri della rete cellulare indicano in genere un’area di copertura.

== Analisi forense di rete

#flow([Identifica e preserva], [Raccogli ed esamina], [Analizza e ricostruisci], [Presenta e rispondi])

Il traffico che non viene registrato può scomparire appena termina lo scambio.

- *Catch-it-as-you-can* salva i pacchetti osservabili per l’analisi successiva e richiede spazio di archiviazione.
- *Stop, look, and listen* filtra i pacchetti in ingresso in tempo reale e richiede capacità di elaborazione.

I log di router, firewall e IDS possono colmare le lacune di entrambe le catture. Per collegare a una persona l’origine di un traffico servono altre prove.

*Livelli OSI.* Fisico → Collegamento dati → Rete → Trasporto → Sessione → Presentazione → Applicazione. Le prove possono essere segnali, frame o registrazioni applicative.

== Ethernet e ARP

#grid(
  columns: (1fr, 1fr), gutter: 15pt, align: top,
  plate("Lesson 4/Pics/lecture04-p13-shared-ethernet.png", "Mezzo condiviso. Un frame percorre il collegamento comune.", height: 23mm),
  plate("Lesson 4/Pics/lecture04-p13-switched-ethernet.png", "Ethernet commutata. Un frame unicast con destinazione nota viene inoltrato alla porta corrispondente.", height: 23mm),
)

Su un mezzo condiviso, i dispositivi collegati possono osservare i frame che raggiungono il segmento. Trasmissioni simultanee possono entrare in collisione. Lo switch inoltra il traffico unicast con destinazione nota verso la porta corrispondente, quindi ciò che si può catturare dipende dalla porta monitorata.

#gridtable((1.16fr, 2.84fr), ([Concetto], [Significato]),
  [Indirizzo MAC], [Indirizzo di livello collegamento a 48 bit. L’FCS rileva errori nel frame.],
  [Cache ARP], [Associa un indirizzo IPv4 locale a un indirizzo MAC.],
  [Tabella dello switch], [Associa un indirizzo MAC a una porta di inoltro.],
  [Modalità promiscua], [La scheda di rete elabora più frame tra quelli che riceve. Una porta mirror può rendere visibile il traffico di altre porte.],
  [Indizi di uno sniffer], [Variazioni ARP o attività sospette sull’host possono motivare una verifica. DHCP e il carico normale possono generare falsi positivi.],
)

1. L’host cerca nella cache ARP l’associazione locale tra IPv4 e MAC.
2. Se manca, invia una richiesta in broadcast.
3. Il destinatario risponde con il proprio MAC. Il mittente può salvarlo nella cache per i frame successivi.

#plate("Lesson 4/Pics/lecture04-p16-arp-resolution.png", "La richiesta è in broadcast, il destinatario risponde e il mittente aggiorna la cache ARP.", width: 81%, height: 44mm)

== Esempio di analisi del traffico su canali cifrati

- Nell’esempio delle app, media e varianza della lunghezza dei pacchetti formano gruppi diversi per Facebook e Twitter. Entrambe restano osservabili anche con il payload cifrato.
- Nell’esempio di videosorveglianza, il movimento cambia lunghezza e tempi dei pacchetti. L’inferenza dipende dalla disposizione della scena, dal movimento della telecamera e dalle altre persone inquadrate.

Interpreta una cattura passiva tenendo conto del punto di raccolta e di eventuali cambiamenti introdotti dal reindirizzamento attivo.

#plate("Lesson 4/Pics/lecture04-p09-application-traffic-statistics.png", "Media e varianza della lunghezza dei pacchetti separano più gruppi di traffico nel dataset della lezione.", width: 80%, height: 49mm)

#lesson(5, [Analisi forense di rete]) <l5>

== File PCAP e riepiloghi del traffico

#plate("Lesson 5/Pics/lecture05-p03-pcap-record-layout.png", "Un PCAP classico contiene un’intestazione globale e un record per ogni pacchetto.", width: 80%, height: 37mm)

- Il *magic number* dell’intestazione globale indica l’ordine dei byte e la risoluzione dei timestamp. L’intestazione indica anche la versione, il tipo di collegamento e lo *snaplen*, cioè il numero massimo di byte salvati per pacchetto.
- Ogni record contiene un timestamp, la lunghezza catturata (`incl_len`), la lunghezza originale (`orig_len`) e i byte salvati. Se la prima lunghezza è minore, verifica se il pacchetto è stato troncato.
- Esportare in CSV facilita il confronto di alcuni campi, ma può lasciare fuori informazioni presenti nel PCAP.

- Un *filtro di cattura* (*capture filter*) decide quali pacchetti salvare. I pacchetti scartati durante la raccolta restano fuori dal file.
- Un *filtro di visualizzazione* (*display filter*) decide quali pacchetti salvati mostrare. Cambiandolo puoi vedere altri pacchetti già presenti nella cattura.

== Analisi dell’instradamento, log dei server e prove wireless

#gridtable((0.95fr, 3.05fr), ([Fonte], [Che cosa registrare e interpretare]),
  [Router], [Rotte, cache ARP, sessioni attive, contatori delle interfacce, configurazione in uso e log. Dai priorità allo stato volatile e documenta l’accesso.],
  [Server], [IP o host, timestamp e fuso orario, richiesta, stato e dimensione della risposta. Confronta con i log di autenticazione e con altre fonti.],
  [Wireless], [Posizione, canale e orario della cattura, più le condizioni del segnale. La visibilità dipende da canale, portata, interferenze e cifratura.],
)

- Un router IPv4 usa l’indirizzo di destinazione per scegliere il prossimo nodo. Un pacchetto catturato a monte può non arrivare a destinazione se scade il TTL o un filtro lo scarta.
- L’indirizzo sorgente può appartenere a un gateway condiviso o a un proxy, oppure può essere stato riassegnato.

- Durante l’acquisizione da un router, confronta il suo orologio con un riferimento, conserva tabelle e sessioni attive e documenta la raccolta in sola lettura prima di riavviare o modificare la configurazione.
- Nell’acquisizione wireless, alternare i canali (*channel hopping*) lascia intervalli in cui ogni canale resta scoperto. Monitorarli insieme riduce le lacune e richiede più elaborazione e spazio.

== Common Log Format

Il Common Log Format di NCSA (CLF) usa i campi nell’ordine `host ident authuser date request status bytes`. Leggi l’orario insieme allo scarto da UTC prima di confrontarlo con registrazioni di altri sistemi.

#block(inset: (x: 8pt, y: 7pt), fill: pale)[
  #show raw: set text(size: 9pt, font: "Liberation Mono")
  #raw("127.0.0.1 user-identifier tomasin [30/Aug/2017:10:25:16 -0700]\n\"GET /apache_pb.gif HTTP/1.0\" 200 1068", block: true)
]

#gridtable((1.05fr, 2.95fr), ([Campo], [Come leggere l’esempio]),
  [Host e identità], [`127.0.0.1` è l’indirizzo client registrato, `user-identifier` il valore di `ident` e `tomasin` l’account autenticato. Un trattino indica un campo d’identità non disponibile.],
  [Ora e richiesta], [Il server registra le 10:25:16 a UTC−07:00 e una GET HTTP/1.0 per `/apache_pb.gif`.],
  [Stato e dimensione], [200 indica successo. La risposta contiene 1068 byte, escluse le intestazioni HTTP.],
)

== Sistemi di rilevamento delle intrusioni

#gridtable((0.8fr, 1.65fr, 1.55fr), ([Tipo], [Dati osservati], [Limiti e vantaggi]),
  [HIDS], [Sull’host. Usa log, chiamate di sistema e stato.], [Vede l’attività dell’endpoint. La copertura è per singolo host.],
  [NIDS], [In rete. Usa pacchetti o caratteristiche rilevate dalle sonde.], [Copertura ampia. Cifratura e posizione delle sonde possono lasciare zone cieche.],
  [PIDS], [Sul protocollo. Monitora un protocollo specifico, per esempio HTTP.], [Visibilità limitata al protocollo scelto.],
  [APIDS], [Sul protocollo applicativo. Esamina scambi dell’applicazione, per esempio richieste SQL.], [Deve avere visibilità su quegli scambi.],
  [Ibrido], [Correla avvisi dell’host e della rete.], [Più contesto. Contano gli errori degli orologi e della correlazione.],
)

- La *Monitor Interface* (MI) riceve il traffico osservato.
- La *Command & Control Interface* (CCI) gestisce comandi e rapporti, di solito su una rete separata.

I limiti di banda possono far perdere pacchetti alla sonda. Sonda e destinatario possono inoltre ricostruire il traffico frammentato in modi diversi, e la cifratura limita l’esame del payload. Confronta gli avvisi di rete con le prove sull’endpoint per capire che cosa l’host abbia davvero ricevuto o elaborato.

- Il *misuse detection* basato su firme riconosce schemi di attacco noti. Le firme vanno aggiornate quando gli attacchi cambiano.
- L’*anomaly detection* basato su profili segnala scostamenti dal comportamento normale. Sia attività insolite sia cambiamenti legittimi possono generare un avviso.

Verifica gli avvisi con altre registrazioni. Un sistema di prevenzione delle intrusioni (IPS) può anche bloccare il traffico.

#lesson(6, [Analisi forense di rete e fusione delle evidenze]) <l6>

== Traceback e ricostruzione dell’attacco

Confronta i registri dei router e, se disponibili, le marcature dei pacchetti per stimare origine e percorso del traffico. Ricostruisci l’evento ordinando le osservazioni e confrontandole con le registrazioni di sensori ed endpoint.

Il traceroute IPv4 può mostrare i nodi intermedi perché un router può rispondere quando scade il TTL della sonda. Le risposte descrivono il percorso delle sonde, che può differire da quello del traffico oggetto d’indagine.

Il *deep web* comprende contenuti che i motori di ricerca comuni non indicizzano, per esempio i servizi onion. Tor usa un circuito di relay e ognuno conosce solo parte delle informazioni sulla connessione. Per collegare origine e destinazione servono prove che vadano oltre ciò che espone un singolo relay.

== Fusione bayesiana delle evidenze

La regola di Bayes aggiorna la probabilità dell’ipotesi $H$ dopo aver osservato $E$. In termini di *odds*, moltiplica le odds a priori per il rapporto di verosimiglianza. Puoi ripetere la moltiplicazione per registrazioni condizionalmente indipendenti. Registrazioni correlate possono contare due volte lo stesso evento.

$ P(H | E) = frac(P(E | H) P(H), P(E)) $

Nell’esempio della lezione, una postazione ha una probabilità a priori di infezione del 5%. Per ogni osservazione, $a$ è la sua verosimiglianza se la postazione è infetta e $b$ se è pulita. Il valore aggiornato diventa il valore a priori della riga successiva.

$ p_"nuovo" = frac(a p, a p + b(1-p)). $

#gridtable((2.3fr, 0.55fr, 0.55fr, 0.8fr), ([Osservazione], [$a$], [$b$], [A posteriori]),
  [Il firewall registra un contatto con un indirizzo sospetto], [0.90], [0.10], [0.3214],
  [Il DNS risolve un dominio associato a malware], [0.85], [0.05], [0.8895],
  [Il log del proxy riporta il download di un eseguibile], [0.80], [0.08], [0.9877],
)

Il primo aggiornamento è $frac(0.90(0.05), 0.90(0.05)+0.10(0.95))$. Il valore finale, 98.77%, assume l’indipendenza condizionata a ogni passaggio. Se i log descrivono attività strettamente collegate, il calcolo può sovrastimare il sostegno all’ipotesi.

== Teoria di Dempster–Shafer

La teoria di Dempster–Shafer parte da un quadro di discernimento $Theta$. Gli esiti elementari sono mutuamente esclusivi e coprono tutte le possibilità considerate nell’analisi.

- Assegna massa a un insieme di esiti quando le prove non permettono di distinguerli. Una massa sull’intero quadro lascia indeterminato l’esito che sostiene.
- La somma delle masse è 1, con $m(emptyset) = 0$.

$ "Bel"(A) = sum_(B subset.eq A) m(B), quad "Pl"(A) = sum_(B inter A != emptyset) m(B) = 1 - "Bel"(Theta without A). $

Se i valori dati sono credenze (*belief*) anziché masse, l’inversione di Möbius ricava la massa assegnata direttamente ad $A$.

$ m(A) = sum_(B subset.eq A) (-1)^(|A|-|B|) "Bel"(B). $

#flow([Interseca gli insiemi], [Moltiplica le masse], [Somma per intersezione], [Normalizza gli insiemi non vuoti])

$ q(C) = sum_(U inter V = C) m_(1)(U)m_(2)(V), quad Z = 1 - q(emptyset), quad m_(12)(C) = q(C) / Z. $

- Per fonti indipendenti sullo stesso quadro, le combinazioni definite danno lo stesso risultato nei due ordini.
- $Z$ è la massa rimasta dopo aver escluso il conflitto $q(emptyset)$. Alcuni esempi chiamano $K$ questa massa residua. Usa la formula per $C$ non vuoto.
- Un $Z$ piccolo può amplificare una massa condivisa molto bassa. Con conflitto totale $Z=0$ e la regola è indefinita.

- La credenza conta il sostegno che implica l’ipotesi. Per un insieme con un solo elemento, coincide con la massa.
- La plausibilità conta il sostegno compatibile con l’ipotesi, anche quando resta indeterminato.

L’intervallo $["Bel"(A), "Pl"(A)]$ delimita le probabilità compatibili con le masse assegnate. L’ampiezza misura il sostegno che può andare in entrambe le direzioni. Per esempio, $[0,1]$ lascia l’ipotesi del tutto irrisolta. Con $[0.2,0.7]$, l’ipotesi ha sostegno almeno 0.2 e il complemento almeno 0.3.

Nell’esempio sul conflitto, due testimoni diversi assegnano massa 0.99 a John e a Barbara, rispettivamente. Entrambi assegnano 0.01 a Sean. L’unica intersezione non vuota con massa positiva è Sean, con $0.01 times 0.01=0.0001$. La normalizzazione divide questo valore per la stessa massa residua e dà 1, anche se entrambe le fonti sostenevano poco Sean.

#lesson(8, [Prove multimediali]) <l8>

== Esercizio A.6

Tre sensori IDS valutano se la rete è sotto attacco ($A$) o funziona in sicurezza ($S$). Le valutazioni condividono il quadro $Theta = {A, S}$, quindi possiamo combinare i primi due sensori e poi aggiungere il terzo.

#gridtable((1.3fr, 0.9fr, 0.9fr, 0.9fr), ([Insieme], [Sensore 1], [Sensore 2], [Sensore 3]),
  [${A}$], [0.30], [0.35], [0.35],
  [${S}$], [0.20], [0.25], [0.10],
  [$Theta$], [0.50], [0.40], [0.55],
)

1. *Combina i sensori 1 e 2.* Il conflitto è $0.30(0.25)+0.20(0.35)=0.145$ e la massa residua è $Z=0.855$. Per l’attacco, somma i prodotti delle tre coppie la cui intersezione è ${A}$.
   $ q({A})=0.30(0.35)+0.30(0.40)+0.50(0.35)=0.400. $
   Prima della normalizzazione, la massa di sicurezza è 0.255 e quella indeterminata è 0.200. Dividendo per 0.855 ottieni $(0.4678, 0.2982, 0.2339)$.
2. *Aggiungi il sensore 3.* Per calcolare la massa dell’attacco, somma i prodotti delle masse delle coppie la cui intersezione contiene solo quell’esito. Incrocia l’attacco precedente con l’attacco o il quadro intero del terzo sensore e il quadro intero precedente con l’attacco. Usa i valori esatti della prima fase.
   $ q_A=frac(0.400,0.855)(0.35+0.55)+frac(0.200,0.855)(0.35) approx 0.502924. $
   Lo stesso calcolo dà $q_S approx 0.217251$ e $q_Theta approx 0.128655$. Dividi per $Z approx 0.848830$ per ottenere $(0.5925,0.2559,0.1516)$.

Assumendo che i sensori forniscano prove indipendenti, il risultato è $ "Bel"(A) approx 0.5925$ e $"Pl"(A) approx 0.7441$. La plausibilità è più alta perché include la massa indeterminata ancora compatibile con un attacco.

== Esercizio A.5

Le possibili cause sono i terminali $A$, $B$ e $C$. John assegna 0.80 ad $A$, 0.10 a $B$ e 0.10 al quadro intero. Paul assegna 0.90 a $C$, 0.05 a ${A,B}$ e 0.05 al quadro intero.

#gridtable((1fr, 2fr, 0.9fr), ([Intersezione], [Contributo prima della normalizzazione], [Massa finale]),
  [${A}$], [$0.80(0.05+0.05)=0.080$], [0.4211],
  [${B}$], [$0.10(0.05+0.05)=0.010$], [0.0526],
  [${C}$], [$0.10(0.90)=0.090$], [0.4737],
  [${A,B}$], [$0.10(0.05)=0.005$], [0.0263],
  [$Theta$], [$0.10(0.05)=0.005$], [0.0263],
)

Le ipotesi che si escludono a vicenda contribuiscono al conflitto con $0.80(0.90)+0.10(0.90)=0.81$. La tabella divide i contributi rimanenti per $Z=0.19$. Il terminale C ha la massa più alta tra gli insiemi con un solo elemento, seguito da A. Dato il conflitto elevato, servono riscontri.

#callout[*Controllo del calcolo.* Scrivi il quadro e compila la tabella delle intersezioni. Somma a parte i contributi dell’insieme vuoto e controlla che le masse finali diano 1. La massa su ${A,B}$ sostiene l’insieme, lasciando indeterminata la scelta tra A e B.]

== Introduzione all’analisi forense multimediale

#flow([Scena], [Acquisizione], [Elaborazione interna], [Modifica e codifica], [Condivisione e ricompressione])

Ogni fase può lasciare tracce, dal sensore alla piattaforma che ricomprime l’immagine. Alcune aiutano a identificare la fonte, altre a localizzare una modifica o a collegare due versioni. Prima di attribuire una traccia a una manipolazione, valuta se può derivare da un’elaborazione ordinaria.

#gridtable((1.11fr, 1.38fr, 1.51fr), ([Traccia], [Che cosa può indicare], [Limite principale]),
  [EXIF o metadati del file], [Fotocamera, software, ora, GPS o cronologia di gestione.], [I tag possono cambiare. Il timestamp del file può riferirsi alla copia.],
  [Tracce del dispositivo o dell’elaborazione], [Possibile fonte o fase di elaborazione.], [Ridimensionamento, compressione e rumore possono attenuare le tracce.],
  [Incoerenze tra regioni], [Un fotomontaggio o un’elaborazione locale.], [Modifiche innocue e contenuto della scena possono avere effetti simili.],
  [Differenze tra versioni], [Possibile origine comune e ordine delle trasformazioni.], [Tra le copie rimaste può mancare l’originale.],
)

== Basi dell’elaborazione dei segnali

#gridtable((0.95fr, 3.05fr), ([Concetto], [Che cosa ricordare]),
  [Campionamento], [Discretizza il tempo o lo spazio. Con periodo $T$, $x[n]=x_(a)(n T)$ e $f_s=1/T$.],
  [Quantizzazione], [Discretizza i valori. $b$ bit danno $2^b$ livelli. La scala di grigi a 8 bit va da 0 a 255. L’RGB con 8 bit per canale usa 24 bit/pixel.],
  [Binarizzazione], [Assegna 1 se $I >= T$ e 0 altrimenti. Otsu sceglie la soglia che minimizza la varianza entro le classi.],
  [Segmentazione], [Separa regioni o primo piano e sfondo. La maschera può essere binaria.],
  [Mappa di profondità e mesh], [La mappa memorizza la distanza per pixel. Una mesh rappresenta una superficie con vertici, spigoli e facce.],
  [Tracciamento 3D], [$J$ articolazioni danno $2J$ coordinate per frame in 2D e $3J$ in 3D. Una posa rigida libera ha 3 traslazioni e 3 rotazioni.],
)

In modo equivalente, Otsu prova le soglie possibili e sceglie quella che massimizza $p_0 p_1 (mu_0 - mu_1)^2$. Per ogni soglia, $p_i$ è la frazione di pixel nella classe $i$ e $mu_i$ è l’intensità media della classe.

- Il video è una serie temporale di frame. L’audio può avere un canale (mono) o due (stereo).
- Una mappa di profondità può aiutare a distinguere una superficie piatta da un volto tridimensionale.
- Fotocamere RGB, sensori di profondità e unità di misura inerziale (IMU) possono fornire dati sul movimento.

#lesson(9, [Analisi forense delle fotocamere e tracce di acquisizione]) <l9>

== Analisi e filtraggio dei segnali

La *trasformata di Fourier* esprime il segnale in funzione delle frequenze.

- In un’immagine, le variazioni lente generano frequenze spaziali basse. I contorni netti contribuiscono a quelle più alte.
- La FFT calcola in modo efficiente la trasformata discreta. La convoluzione nel dominio del segnale diventa una moltiplicazione degli spettri.
- Lo spettrogramma mostra come varia lo spettro nel tempo. Finestre più brevi localizzano meglio gli eventi, ma riducono la risoluzione in frequenza.

Dato un ingresso $x[n]$ e un filtro con risposta impulsiva $h[n]$, la somma di convoluzione dà l’uscita al campione $n$.

$ y[n] = (h * x)[n] = sum_i x[i] h[n-i]. $

La DFT diretta calcola gli $N$ coefficienti in frequenza $X[k]$. L’inversa somma gli stessi coefficienti con segno opposto all’esponente e fattore $1/N$.

$ X[k] = sum_(n=0)^(N-1) x[n] exp(-j 2 pi k n / N), quad
  x[n] = frac(1, N) sum_(k=0)^(N-1) X[k] exp(j 2 pi k n / N). $

Per un’immagine $i[x,y]$ di dimensioni $N times M$, la trasformata dà un coefficiente per ogni coppia di frequenze spaziali $(u,v)$. Ogni coordinata è divisa per la lunghezza del proprio asse.

$ I[u,v] = sum_(x=0)^(N-1) sum_(y=0)^(M-1) i[x,y] exp(-j 2 pi (frac(u x, N) + frac(v y, M))). $

L’inversa somma su $u,v$ con esponente positivo e divide per $N M$.

#gridtable((0.9fr, 3.1fr), ([Filtro], [Effetto]),
  [Passa-basso], [Attenua le variazioni fini e può eliminare dettagli.],
  [Passa-alto], [Evidenzia le variazioni rapide e può amplificare il rumore.],
  [Passa-banda], [Mantiene un intervallo selezionato per separare i contributi in frequenza.],
)

== Fotocamere digitali, stampanti e scanner

#flow([Ottica], [Sensore CCD o CMOS], [CFA e demosaicizzazione], [Elaborazione interna], [Codifica e memoria])

- La distorsione radiale incurva le linee. L’aberrazione cromatica laterale sposta i canali di colore l’uno rispetto all’altro. Correzioni, ritagli e scene semplici rendono meno visibili queste tracce.
- Nelle stampe e nelle scansioni, deposito d’inchiostro o toner, retini e bande possono aiutare a distinguere ciò che ha lasciato la stampante da ciò che ha aggiunto lo scanner.

#gridtable((0.95fr, 3.05fr), ([Modello dell’ottica], [Che cosa stimare]),
  [Distorsione radiale], [Dal raggio distorto $r_d$ ricava quello corretto $r_u=r_d+k_1 r_d^3+k_2 r_d^5$. Entrambi sono misurati dal centro della distorsione.],
  [Aberrazione cromatica laterale], [Il modello a due colori dà $bold(p)_R = alpha(bold(p)_B-bold(c))+bold(c)$. Stima la scala relativa $alpha$ intorno al centro $bold(c)$, spesso usando il verde come riferimento pratico. Una stima locale può differire dal resto dell’immagine.],
)

- Il CCD trasferisce pacchetti di carica a un amplificatore attraverso registri a scorrimento.
- Un sensore CMOS a pixel attivi usa circuiti locali nei pixel. Seleziona le righe per leggerne le tensioni sulle linee di colonna.

#block(breakable: false)[
  - Il rumore fotonico e quello di lettura variano tra acquisizioni.
  - La non uniformità del segnale al buio aggiunge un pattern fisso.
  - La non uniformità della fotorisposta (PRNU) deriva da differenze moltiplicative e relativamente stabili nella risposta dei fotositi.
]

== Stima e rilevamento della PRNU

=== Dal modello del sensore al residuo

Per un fotosito, $I_0$ è l’intensità ideale, $K$ una piccola variazione ripetibile del guadagno e $Theta$ rappresenta l’altro rumore. Il valore misurato contiene il prodotto $I_0 K$, quindi il contributo della PRNU cresce con l’intensità fino alla saturazione.

$ I = I_0 (1+K) + Theta. $

Sottrai da ogni immagine misurata $I_i$ il riferimento filtrato $F(I_i)$ per rimuovere gran parte della struttura della scena. Il termine del sensore che rimane è proporzionale all’intensità. Usa l’intensità misurata al posto di quella ideale, ignota, e raggruppa in $Sigma_i$ l’errore di approssimazione, il rumore residuo e l’errore del filtraggio.

$ W_i = I_i - F(I_i) approx I_i K + Sigma_i. $

#grid(
  columns: (1fr, 1fr), gutter: 14pt, align: horizon,
  plate("Lesson 9/Pics/lecture09-p43-prnu-residual-derivation.png", "Il pattern del sensore, pesato per l’intensità, è separato dagli altri termini del residuo.", height: 38mm),
  [
    I *flat field* luminosi e non saturi contengono poca struttura della scena. Stima $K$ pixel per pixel sui residui di riferimento con i minimi quadrati, usando $I_i$ come predittore.

    $ hat(K) = frac(sum_i I_i W_i, sum_i I_i^2). $
  ],
)

=== Confronto con l’immagine in esame

Per l’immagine in esame $J$, confronta il residuo $J-F(J)$ con il pattern atteso $J hat(K)$. La correlazione incrociata normalizzata (NCC) centra entrambe le matrici allineate prima di misurarne la somiglianza.

$ rho = frac(⟨ X - overline(X), Y - overline(Y) ⟩, norm(X - overline(X)) norm(Y - overline(Y))). $

Calcola $rho(s)$ per più traslazioni. Alla traslazione del picco $s_p$, la *peak-to-correlation energy* (PCE) confronta il quadrato del picco con la media della correlazione al quadrato sulle traslazioni di fondo $cal(S)$. Segue la forma senza segno.

$ "PCE" = frac(rho(s_p)^2, frac(1, |cal(S)|) sum_(s in cal(S)) rho(s)^2). $

#grid(
  columns: (1.12fr, 0.88fr), gutter: 14pt, align: horizon,
  plate("Lesson 9/Pics/lecture09-p45-prnu-workflow.png", "Stima e confronto della PRNU.", height: 40mm),
  [Una corrispondenza forte sostiene l’ipotesi del sensore candidato. Compressione, ritaglio, ridimensionamento, saturazione e texture della scena possono renderla più difficile da trovare. La regolarità della CFA può indicare caratteristiche di acquisizione o di elaborazione condivise dalle fotocamere di uno stesso modello.],
)

#lesson(10, [Acquisizione e analisi forense di immagini e audio]) <l10>

== PRNU nella pratica

La lezione consiglia circa 10–20 flat field ben esposti e non saturi per ogni impronta del sensore. Nella demo, entrambi i candidati sono stati confrontati con la stessa foto dell’ufficio.

- Il telefono non ha dato un picco di correlazione distinto. La PCE era circa −1.2.
- La fotocamera ha dato un picco netto e una PCE di circa 213, a sostegno della corrispondenza.

La demo usa una versione con segno della PCE della lezione 9. Un picco negativo può quindi dare un punteggio negativo.

La probabilità stimata di falso allarme, circa $10^(-48)$, descrive quanto è raro un punteggio così alto sotto l’ipotesi di mancata corrispondenza. Per stimare la probabilità che la foto provenga dalla fotocamera servirebbero anche un modello per le corrispondenze e una probabilità a priori.

== Modello della fotocamera e rilevamento dell’interpolazione CFA

In una fotocamera a sensore singolo, una matrice di filtri colore (CFA) permette a ogni fotosito di misurare una banda di colore. Una cella Bayer $2 times 2$ ha due siti verdi, uno rosso e uno blu. La fotocamera stima i valori mancanti con la *demosaicizzazione*, un’interpolazione che lascia correlazioni regolari. Il ridimensionamento può produrre pattern simili.

Nel canale verde qui sotto, usa i campioni misurati sopra e sotto ogni cella vuota. Il primo valore evidenziato è $(10+12)/2=11$, il secondo $(12+6)/2=9$.

#plate("Lesson 10/Pics/lecture10-p10-green-channel-interpolation.png", "A sinistra ci sono solo i campioni verdi misurati. A destra compaiono anche due stime.", width: 76%, height: 39mm)

#flow([Predici dai vicini], [Calcola i residui], [Stima i pesi a posteriori], [Ristima i coefficienti], [Analizza con Fourier])

Adatta un predittore per un canale di colore usando gli scarti $(u,v)$ nel vicinato $cal(N)$. Imposta a zero il peso del centro per usare solo i campioni vicini. Il residuo misura quanto il pixel segue la previsione.

$ hat(I)_(d)(x,y)=sum_((u,v) in cal(N)) alpha_(u,v) I(x+u,y+v),
  quad r(x,y)=I(x,y)-hat(I)_(d)(x,y). $

Il passo E confronta due modelli per ogni residuo.

- Se il pixel segue il modello di interpolazione, usa una gaussiana a media nulla e varianza $sigma^2$.
- Per l’alternativa, usa la densità uniforme $1/delta$ sull’intervallo di ampiezza $delta$.

Con probabilità a priori uguali, $w$ è la probabilità che il pixel segua il modello di interpolazione.

$ L_"int"=frac(exp(-r^2/(2 sigma^2)), sigma sqrt(2 pi)),
  quad w(x,y)=frac(L_"int",L_"int"+1/delta). $

#grid(
  columns: (1.1fr, 1fr), gutter: 14pt, align: horizon,
  [Nel passo M, ristima i coefficienti $alpha$ minimizzando $sum_(x,y) w(x,y) r(x,y)^2$ e aggiorna la varianza. Dopo la convergenza, calcola il modulo della trasformata di Fourier della mappa dei pesi finali. Siti interpolati periodici possono produrre picchi distinti. Ricampionamento e compressione ne influenzano l’interpretazione.],
  plate("Lesson 10/Pics/lecture10-p20-cfa-probability-maps-and-spectra.png", "Immagini, mappe di probabilità e moduli delle trasformate di Fourier.", height: 49mm),
)

== Compressione

#flow([Da RGB a YCbCr], [Campiona la crominanza], [DCT 8 × 8], [Quantizza], [Codifica entropica])

- Il JPEG baseline trasforma ogni blocco in coefficienti di frequenza spaziale, li quantizza e applica la codifica entropica. La quantizzazione perde informazione. Passi grandi possono produrre artefatti a blocchi (*blocking*) e oscillazioni (*ringing*).
- Un codec senza perdita ricostruisce i valori ricevuti. GIF codifica gli indici della tavolozza senza perdita, ma la conversione alla tavolozza può già scartare colori.

Nella DCT il coefficiente DC rappresenta la media del blocco a meno di fattori di scala e traslazione. I coefficienti AC descrivono le variazioni. Molti di quelli piccoli diventano zero dopo la quantizzazione.

- Nell’esempio della lezione, dividi $(39,38,37,38)$ per il passo 2 e arrotonda per difetto. Ottieni gli indici $(19,19,18,19)$.
- Moltiplica gli indici per 2 per ricostruire $(38,38,36,38)$. Gli errori sono $(1,0,1,0)$.

Il JPEG di solito arrotonda al livello di quantizzazione più vicino.

$ "MSE" = (1/N) sum_i (a_i - b_i)^2, quad "PSNR" = 10 log_10 (I_"max"^2 / "MSE"). $

- A parità di valore di picco, una PSNR più alta indica un errore quadratico più basso. Alcuni errori visibili possono comunque dare punteggi alti. L’analisi tasso–distorsione confronta l’errore a un dato bitrate.
- Nel video, la compensazione del movimento predice un blocco da un altro frame e codifica la differenza residua. A bitrate costante, il movimento può ridurre la qualità. Un’impostazione a qualità costante lascia variare il bitrate.

== Somiglianza strutturale e qualità JPEG

SSIM confronta luminanza, contrasto e struttura usando le medie locali $mu_a,mu_b$, le varianze $sigma_a^2,sigma_b^2$ e la covarianza $sigma_(a b)$. Le costanti $c_1,c_2$ stabilizzano i denominatori.

$ "SSIM"(a,b) = frac(
    (2 mu_a mu_b+c_1)(2 sigma_(a b)+c_2),
    (mu_a^2+mu_b^2+c_1)(sigma_a^2+sigma_b^2+c_2),
  ). $

La lezione confronta due codifiche JPEG di un’immagine RGB a 24 bit con fattori di qualità (QF) diversi. Dividi 24 per il numero di bit per pixel dopo la compressione per ottenere il fattore di riduzione.

#grid(
  columns: (1.36fr, 1fr), gutter: 15pt, align: horizon,
  gridtable((0.6fr, 1fr, 1fr, 1.15fr), ([QF], [PSNR], [Bit/pixel], [Riduzione]),
    [90], [41.26 dB], [2.31 bpp], [$24/2.31 approx 10.4$],
    [10], [31.98 dB], [0.31 bpp], [$24/0.31 approx 77.4$],
  ),
  plate("Lesson 10/Pics/lecture10-p25-jpeg-quality-comparison.png", "JPEG con fattori di qualità 90 e 10. Gli ingrandimenti mostrano la differenza negli artefatti a blocchi.", height: 45mm),
)

Con un fattore di qualità di 10, i blocchi si vedono di più nel cielo. Il fattore di qualità è un’impostazione del codificatore. La PSNR si misura confrontando riferimento e immagine ricostruita.

== Compressione JPEG doppia o multipla

Quando entrambe le codifiche JPEG usano la stessa griglia di blocchi, il secondo quantizzatore riceve coefficienti che il primo ha già arrotondato a multipli di $Q_1$. Applicare $Q_2$ a questi valori può lasciare vuoti o picchi nel nuovo istogramma.

$ k_2 = "round"(Q_1 "round"(c / Q_1) / Q_2). $

#gridtable((0.91fr, 3.09fr), ([Passaggi], [Effetto sull’istogramma nell’esempio]),
  [$Q_1 = 3, Q_2 = 2$], [I valori ricostruiti 0, 3 e 6 danno gli indici 0, 2 e 3, arrotondando per eccesso i valori a metà. Alcuni intervalli restano vuoti.],
  [$Q_1 = 2, Q_2 = 3$], [I valori 2 e 4 finiscono nello stesso intervallo. Più valori in ingresso possono produrre conteggi alti e bassi che si ripetono.],
)

#plate("Lesson 10/Pics/lecture10-p37-double-quantization-histograms.png", "Gli istogrammi a compressione singola e doppia usano lo stesso passo di quantizzazione finale.", width: 84%, height: 44mm)

Un pattern del genere può indicare una codifica JPEG precedente. Prima di interpretarlo, verifica se il ridimensionamento o lo spostamento della griglia dei blocchi può averlo alterato e se l’elaborazione ordinaria della piattaforma può spiegare la seconda codifica.

== Registrazione audio digitale

#flow([Pressione dell’aria], [Tensione del microfono], [Campionamento e quantizzazione], [Codifica digitale])

- Un convertitore analogico-digitale campiona e quantizza il segnale del microfono.
- In MP3, un banco di filtri e un modello psicoacustico guidano l’allocazione dei bit nel codificatore.
- In riproduzione, un convertitore digitale-analogico e un filtro di ricostruzione producono un segnale continuo.

== Analisi forense dell’audio

Cambiamenti bruschi nel rumore di fondo, nel riverbero, nelle tracce del codec o nel ronzio possono aiutare a localizzare discontinuità e a verificare la catena di registrazione dichiarata.

La frequenza della rete elettrica (ENF) varia leggermente intorno a 50 o 60 Hz. Se la registrazione capta queste variazioni, confrontane l’andamento temporale con i dati di riferimento della rete. Il confronto richiede un segnale di qualità sufficiente e riferimenti che coprano il periodo.

#flow([STFT su finestre sovrapposte], [Fondamentale e armoniche], [Segui il picco spettrale], [Confronta col riferimento])

Per ogni finestra, combina la potenza vicino alla fondamentale $f_0$ e alle sue armoniche. Calcola $S(f)=sum_(k=1)^L w_k P_(B,k)(k f)$ per frequenze $f$ vicine a $f_0$, dove $P_(B,k)$ è lo spettro di potenza limitato alla banda attorno all’armonica $k$ e $w_k$ è il suo peso. Il picco dà un punto della traiettoria ENF. Dispositivi sulla stessa rete sincrona possono condividere queste fluttuazioni.

#plate("Lesson 10/Pics/lecture10-p47-enf-grid-examples.png", "Esempi di traiettorie ENF stimate in punti diversi delle reti elettriche.", width: 90%, height: 32mm)

Il suono diretto arriva di solito prima delle riflessioni. Ritardi e decadimento danno indizi sull’ambiente e sulla sua geometria. Il modello $y(t)=x(t) * h(t)$ li rappresenta tramite la risposta impulsiva $h$. Il simbolo $*$ indica la convoluzione.

Microfoni dinamici, a condensatore ed electret possono lasciare tracce diverse. La configurazione di registrazione influisce su ciò che si può misurare. Puoi confrontare con dati di riferimento caratteristiche come MFCC, LPCC o coefficienti di predizione lineare percettiva. Sovrapposizioni tra dispositivi, acustica dell’ambiente ed elaborazioni successive limitano l’attribuzione.

#lesson(11, [Analisi multimediale e relazione forense]) <l11>

== Miglioramento della qualità

Lavora su una copia e scegli l’intervento in base al difetto che vedi o senti. Confrontare il risultato con l’originale aiuta a capire se un dettaglio apparente era già presente prima dell’elaborazione.

#gridtable((1.1fr, 2.9fr), ([Problema], [Metodo e limite]),
  [Contrasto basso], [Estendi l’intervallo di intensità, applica una correzione gamma o equalizza l’istogramma. Un esponente gamma minore di 1 schiarisce i mezzitoni normalizzati. L’equalizzazione può amplificare il rumore.],
  [Contorni poco netti], [La maschera di contrasto aggiunge all’originale un residuo passa-alto scalato. Può amplificare anche rumore o aloni.],
  [Soggetto piccolo], [Interpola per ingrandire e ispezionare. Frame indipendenti e allineati possono migliorare la risoluzione. La sola interpolazione non aggiunge dettagli misurati.],
  [Sfocatura o distorsione], [Riduci la sfocatura con un modello adatto, correggi l’ottica o applica una trasformazione prospettica planare a quattro punti. Stime scadenti introducono artefatti.],
  [Video e rumore], [Allinea e integra i frame, stabilizza il movimento, deinterlaccia i campi o separa i flussi delle telecamere con la demultiplazione. Il disallineamento crea immagini fantasma.],
  [Interferenze audio], [Ascolta, osserva lo spettrogramma, seleziona le bande e riduci ronzii, scatti o riverbero. Se il parlato occupa le stesse frequenze, puoi perderne una parte.],
)

== Calcoli di contrasto e nitidezza

Per un’intensità normalizzata $I$, la legge di potenza dà prima $J=I^gamma$. Poi rimappa l’intervallo scelto $[m,M]$ di $J$ in $[0,1]$ con la formula qui sotto. Puoi scegliere i limiti in base al caso o usare minimo e massimo osservati. Annota quali hai usato.

$ I' = frac(J-m, M-m), quad M != m. $

L’equalizzazione usa l’istogramma cumulativo al posto di una legge di potenza fissa. Nell’implementazione a 8 bit, $C(g)$ è il conteggio cumulativo al livello $g$, $C_"min"$ il primo conteggio non nullo e $N$ il numero di pixel. Sottraendo $C_"min"$, il primo livello occupato va a zero. Un’immagine costante ha $N=C_"min"$ e si può lasciare com’è.

$ g' = 255 frac(C(g) - C_"min", N - C_"min"). $

La maschera di contrasto aggiunge un residuo scalato, $I_"out" = I + k (I - G * I)$, dove $G*I$ è l’immagine sfocata. La lezione propone anche questo kernel per aumentare la nitidezza.

$ K = mat(0,-1,0; -1,5,-1; 0,-1,0). $

I pesi sommano a 1, quindi una regione costante mantiene il suo valore lontano dai bordi. I pesi negativi dei vicini accentuano le differenze locali intorno ai contorni.

== Miglioramento dell’audio

#block(breakable: false)[
  Un filtro può ridurre il rumore concentrato in una banda. Anche il parlato nella stessa banda cambia, e parole più nitide possono lasciare incerta l’attribuzione della voce. L’esempio di separazione vocale usa insieme tempo e frequenza.

  1. Usa la STFT e stima il fondo ripetitivo a partire da frame simili.
  2. Applica maschere morbide (*soft masks*) per separare i moduli delle componenti in primo piano e di fondo.
  3. Usa le informazioni di fase e la STFT inversa per ricostruire la forma d’onda da ascoltare.
]

== Esempio del volto in scarsa luce

#flow([Frame originale], [Riduci il rumore], [Correggi gamma], [Aumenta la nitidezza], [Ritaglia e ingrandisci])

#grid(
  columns: (1.42fr, 1fr), gutter: 15pt, align: top,
  plate("Lesson 11/Pics/page-025-figure-01.png", "Frame originale. Il volto è piccolo e la scena è scura.", height: 50mm),
  plate("Lesson 11/Pics/page-031-figure-01.png", "Il ritaglio da 70 × 70, ingrandito 3× fino a 210 × 210.", height: 50mm),
)

Nel rapporto di esempio, la regione selezionata parte dalla riga 350 e dalla colonna 290. La riduzione del rumore e la regolazione del contrasto facilitano l’esame del volto prima di aumentare la nitidezza. Ingrandire la regione rende più visibili gli stessi campioni acquisiti.

- Il rapporto di esempio indica $m=0.1$, $M=0.5$ e $gamma=1.1$.
- Il codice della dimostrazione prima estende l’intervallo osservato, poi eleva le intensità normalizzate alla potenza 1.1.

Un esponente di 1.1 da solo scurisce i valori intermedi. La precedente estensione del contrasto può comunque schiarire il risultato. Annota l’ordine delle operazioni e i limiti usati per ogni elaborato.

== Come scrivere una relazione

#gridtable((1.13fr, 2.87fr), ([Sezione], [Che cosa includere]),
  [Sintesi], [Quesito, lavoro svolto e risposta diretta.],
  [Prove e materiali], [File ricevuti e prodotti, con identificativi e hash, più strumenti, versioni, ambiente e allegati.],
  [Acquisizione e analisi], [Spiega quali porzioni hai estratto e perché. Riporta procedure, parametri e osservazioni.],
  [Conclusioni], [Rispondi al quesito con le osservazioni a sostegno, le incertezze residue e le spiegazioni alternative.],
)

Fornisci i file, i dettagli del software e i parametri necessari a un secondo operatore per riprodurre il risultato. Nella relazione indica su quali osservazioni si basa la conclusione.

#lesson(12, [Integrità multimediale]) <l12>

== Falsificazione delle immagini

#gridtable((1.13fr, 2.87fr), ([Domanda], [Traccia o verifica]),
  [Le parti provengono da fonti diverse?], [Controlla la coerenza locale di PRNU, CFA, rumore e tracce di doppio JPEG. Un fotomontaggio può creare un confine tra tracce diverse.],
  [Ci sono parti copiate nella stessa immagine?], [Individua riquadri o caratteristiche ripetute e verifica la geometria. Le texture ripetute naturalmente possono dare falsi riscontri.],
  [La scena rispetta la fisica?], [Verifica la convergenza delle ombre, le stime dell’illuminazione e i riflessi su superfici piane. Prospettiva ed errori di misura influiscono sulla verifica.],
  [Il video è compatibile con la scena dichiarata?], [Confronta il moto dopo la correzione prospettica e verifica se il riverbero dell’audio è coerente con la geometria visiva.],
)

#plate("Lesson 12/Pics/lecture12-p06-butterfly-splice-and-local-footprints.png", "In un fotomontaggio, le tracce locali di PRNU, CFA e doppio JPEG possono risultare incoerenti.", width: 87%, height: 49mm)

- Con una sola sorgente luminosa, le rette che collegano i punti dell’oggetto alle rispettive ombre pongono vincoli sulla posizione della luce nell’immagine.
- Le coppie di punti e riflessi in uno specchio piano danno vincoli simili.

Se le rette non convergono come previsto, verifica le ipotesi sulla scena e sulla proiezione prima di attribuire la discrepanza a una modifica.

#plate("Lesson 12/Pics/lecture12-p12-snow-scene-shadow-comparison.png", "Confronto tra le rette delle ombre nella scena innevata originale e in quella sintetica.", width: 84%, height: 39mm)

Forensically consente più verifiche sulla stessa immagine.

- Il rilevamento dei cloni individua regioni ripetute.
- L’analisi del rumore può segnalare differenze locali.
- L’analisi del livello di errore (ELA) mostra dove la ricompressione cambia di più l’immagine. Texture e compressioni precedenti possono influire su queste differenze. Confronta il risultato con le altre verifiche.

== Falsificazione multimediale e sicurezza informatica

- Sostituzione, rianimazione e sintesi del volto possono lasciare indizi nella texture, nella coerenza tra frame o nel dominio della frequenza.
- Una verifica JPEG confronta le cifre iniziali dei valori assoluti dei coefficienti DCT quantizzati e non nulli con un riferimento, per esempio la legge di Benford $P(D=d)=log_10(1+1/d)$. Conteggi insoliti possono derivare anche dall’elaborazione o da un riferimento inadatto. Cerca altri riscontri prima di concludere che ci sia stata una manipolazione.

== Occultamento dei dati, watermarking e steganalisi

#gridtable((1.12fr, 2.88fr), ([Termine], [Obiettivo]),
  [Watermarking], [Associa un marchio al contenuto ospite per indicarne l’origine o la proprietà, autenticarlo o tracciare una copia. Un rilevatore può verificare la presenza del marchio.],
  [Steganografia], [Nasconde la presenza di un messaggio in un contenuto di copertura. La steganalisi cerca tracce dell’inserimento.],
  [Crittografia], [Protegge il contenuto del messaggio, la cui esistenza può restare visibile.],
  [Fingerprinting], [Inserisce un identificativo del destinatario per risalire a una copia distribuita.],
  [Occultamento reversibile], [Permette di recuperare il messaggio e di ricostruire esattamente il contenuto ospite originale.],
  [Fragile o robusto], [Un marchio fragile cambia dopo una modifica. Uno robusto è progettato per resistere alle elaborazioni ordinarie.],
)

=== Un modello di occultamento dei dati

#gridtable((1.12fr, 2.88fr), ([Famiglia], [Come viene trasportato il simbolo]),
  [Spread spectrum additivo], [Il marchio aggiunge un impulso basato su chiave e distribuito su molti campioni. In recupero cieco, il segnale ospite originale contribuisce all’interferenza.],
  [Basato sulla quantizzazione], [Il simbolo seleziona un quantizzatore, quindi i livelli di ricostruzione trasportano il messaggio. Il modello ideale elimina il termine additivo di interferenza del segnale ospite.],
  [STDM], [Lo Spread-Transform Dither Modulation quantizza la proiezione del segnale ospite lungo una direzione di spreading.],
)

#flow([Analizza l’ospite], [Genera il codice con la chiave], [Inserisci il marchio], [Elabora o trasmetti], [Rileva o decodifica])

Nel modello più semplice, il campione marcato è $y=x+alpha b$, con $b=-1$ oppure $+1$. Se hai l’originale $x$, sottrailo e usa il segno per recuperare $b$. Un rilevatore cieco deve stimare o sopprimere il contributo del segnale ospite.

=== Costruzione dell’impulso

1. Usa la chiave per dividere un’immagine $N times N$ in $M$ regioni disgiunte $T_i$. Regioni uguali hanno $N^2/M$ pixel ciascuna e ognuna trasporta un simbolo $b_i$.
2. Imposta la maschera percettiva $alpha[n]$ in modo da usare un marchio più forte dove il cambiamento si nota meno. Nell’esempio della lezione, la maschera è il modulo $sqrt(h[n]^2+v[n]^2)$ dei gradienti orizzontale e verticale smussati.
3. Moltiplica la maschera per la sequenza pseudocasuale $s[n]$ generata con la chiave, con media zero e varianza unitaria, per ottenere l’impulso.

$ p_(i)[n] = cases(alpha[n] s[n] "se" n in T_i, 0 "altrimenti"),
  quad w[n] = sum_(i=0)^(M-1) b_i p_(i)[n],
  quad y[n] = x[n] + w[n]. $

#plate("Lesson 12/Pics/lecture12-p44-spread-spectrum-encoder.png", "Il codificatore combina maschera percettiva e sequenza basata su chiave, assegna i bit alle regioni e aggiunge il marchio all’ospite.", width: 69%, height: 38mm)

=== Rilevamento e prestazioni

In una regione, $bold(p)$ è l’impulso recuperato e $gamma$ l’intensità del marchio. Correlare i campioni marcati con l’impulso somma i contributi del bit su tutta la regione. Il termine del segnale ospite può ancora influire sulla decisione basata sul segno.

$ bold(y) = bold(x) + gamma b bold(p), quad hat(b) = "sgn"(⟨bold(y), bold(p)⟩). $

$ ⟨bold(y), bold(p)⟩ = ⟨bold(x), bold(p)⟩ + gamma b norm(bold(p))^2. $

Il secondo termine si somma coerentemente nella regione. Il primo è l’interferenza del segnale ospite e tende a compensarsi quando campioni e impulso sono incorrelati. Nel modello della lezione, con campioni ospiti gaussiani indipendenti a media zero e bit equiprobabili, il test del segno è ottimo.

#plate("Lesson 12/Pics/lecture12-p45-detection-and-decoding-workflow.png", "Preelabora e sincronizza con la chiave. Poi verifica la presenza del marchio o decodifica il messaggio.", width: 75%, height: 35mm)

- Per rilevare la presenza del marchio, la curva ROC mostra il tasso di rilevamento in funzione del tasso di falsi allarmi al variare della soglia.
- Per recuperare il messaggio, il tasso di errore sui bit (BER) è la frazione di bit decodificati in modo errato.

Un’inserzione più forte o un maggior numero di campioni per bit può ridurre gli errori. Un marchio più forte può diventare più visibile e più campioni per bit lasciano spazio a meno bit. Compressione, filtraggio e trasformazioni geometriche possono indebolire il marchio o desincronizzare il rilevatore.

#lesson(13, [Social media, IoT e rilevamento delle anomalie]) <l13>

== Analisi forense dei social media

#flow([Raccogli post e metadati], [Costruisci la cronologia], [Mappa le interazioni], [Confronta le copie])

- Ordina post, menzioni, commenti e attività dei gruppi in una cronologia. Un grafo può rappresentare utenti o contenuti come nodi e interazioni come archi.
- Salva contesto, identificativi, timestamp e metodo di raccolta. Un post può cambiare o scomparire e l’esportazione della piattaforma può mostrare solo parte dell’attività.
- Usa altre registrazioni per stabilire chi controllava l’account in quel momento.

Quando circolano più versioni di un’immagine, stima quanto differisce ogni coppia e usa le distanze per costruire un grafo pesato. La filogenesi risultante propone quali versioni derivano da altre. Ritagli, ricompressioni e versioni mancanti possono rendere difficile identificare l’originale.

#plate("Lesson 13/Pics/lecture13-p10-image-phylogeny-tree.png", "Albero orientato delle possibili relazioni di derivazione tra versioni dell’immagine.", width: 75%, height: 45mm)

== Analisi forense dell’IoT

#gridtable((0.95fr, 3.05fr), ([Livello], [Possibili prove]),
  [Dispositivo], [Firmware, valori dei sensori, impostazioni locali, log e memoria. L’hardware proprietario può limitare l’accesso.],
  [Rete], [Connessioni, pacchetti, comportamento del protocollo e tempi. Contano visibilità e cifratura.],
  [Cloud o app], [Account, configurazioni, comandi, backup e log remoti. L’accesso dipende dal fornitore e dai tempi di conservazione.],
)

- Individua quali dispositivi e servizi cloud interagiscono prima di cambiare lo stato del sistema.
- Conserva i log che scadono in fretta. Usa identificativi e posizioni insieme ai timestamp, perché la deriva degli orologi può assegnare orari diversi a eventi collegati.
- Annota i limiti del recupero, per esempio un formato proprietario o dati conservati da remoto.

Un assistente vocale può lasciare prove sul dispositivo e nei registri del fornitore. I dati aggregati di Strava possono rivelare percorsi ripetuti intorno a luoghi sensibili. In entrambi i casi, verifica chi potrebbe aver generato le registrazioni su cui si basa l’inferenza.

== Rilevamento delle anomalie

Ciò che conta come anomalia dipende dal comportamento atteso. Rumore o un cambiamento ordinario possono dare un punteggio alto se il modello di riferimento è troppo ristretto. WDAD assume che le anomalie seguano una distribuzione ben definita, ipotesi difficile da giustificare per nuovi guasti, ambienti mutevoli o eventi rari con poche etichette.

#gridtable((0.9fr, 3.1fr), ([Tipo], [Definizione ed esempio]),
  [Puntuale], [Una singola osservazione insolita, per esempio un picco alto e isolato.],
  [Contestuale], [Insolita per le circostanze, per esempio una temperatura comune osservata nella stagione sbagliata.],
  [Collettiva], [Un segmento o gruppo è insolito anche se i singoli valori sembrano normali.],
)

In una serie temporale con tendenza o stagionalità, sottrai queste componenti prima di valutare il residuo. Altrimenti una variazione stagionale normale può sembrare un’anomalia.

#gridtable((1.12fr, 2.88fr), ([Famiglia], [Come funziona e quali limiti ha]),
  [Statistica o predittiva], [Misura lo scostamento da un modello del comportamento nominale. Un cambio di contesto può rendere il modello inaffidabile.],
  [Distanza e densità], [Confronta i vicini o la densità locale. Il risultato dipende dalla scala, dal numero di dimensioni e dall’ampiezza del vicinato.],
  [Isolamento], [Le partizioni casuali tendono a isolare i campioni insoliti con meno suddivisioni. Il punteggio dipende dai dati e dalla normalizzazione.],
  [Ricostruzione], [Misura l’errore di ricostruzione di un modello addestrato. Anche un input insolito può avere un errore piccolo.],
)

- L’apprendimento supervisionato usa etichette sia per le osservazioni nominali sia per quelle anomale.
- L’addestramento su soli dati nominali adatta il modello agli esempi normali e lo verifica su dati misti.
- L’apprendimento *positive–unlabeled* usa esempi etichettati di una classe e un insieme misto senza etichette note.
- I metodi non supervisionati usano la struttura dei dati senza etichette. Per esempio, possono cercare osservazioni isolate o in regioni poco dense.

=== Metriche per esiti binari

#gridtable((1.12fr, 2.88fr), ([Metrica], [Calcolo o uso]),
  [Precisione e recall], [$"PPV" = "TP"/("TP"+"FP")$ e $"TPR" = "TP"/("TP"+"FN")$.],
  [Specificità e FPR], [$"TNR" = "TN"/("TN"+"FP")$ e $"FPR" = 1 - "TNR"$.],
  [F1 e accuratezza], [$F_1 = 2 "TP"/(2 "TP" + "FP" + "FN")$. L’accuratezza è la frazione di decisioni corrette e può nascondere eventi rari mancati.],
  [Media geometrica (G-mean)], [$sqrt("TPR" "TNR")$ combina il recall per le anomalie e quello per le osservazioni nominali.],
  [ROC e PR], [La ROC confronta TPR e FPR. La PR confronta precisione e recall al variare della soglia.],
)

TP e TN contano i veri positivi e i veri negativi. FP conta i falsi allarmi e FN gli eventi mancati. Con 12 veri positivi, 3 falsi allarmi e 8 eventi mancati, la precisione è 0.80 e il recall 0.60. Spostare la soglia dipende dal costo di eventi mancati e avvisi inutili.

Il coefficiente di correlazione di Matthews (MCC) usa tutte e quattro le voci della matrice di confusione. Quando le anomalie sono rare, confronta MCC e recall con l’accuratezza per vedere se un punteggio complessivo alto nasconde anomalie mancate.

$ "MCC" = frac(
    "TP" "TN" - "FP" "FN",
    sqrt(("TP"+"FP")("TP"+"FN")("TN"+"FP")("TN"+"FN")),
  ). $

#plate("Lesson 13/Pics/lecture13-p46-binary-metric-comparison.png", "Diversi rilevatori hanno accuratezza quasi identica, ma recall e MCC molto diversi.", width: 90%, height: 61mm)

=== Metriche per punti di cambiamento e finestre

Il rilevamento puntuale etichetta le osservazioni. Il rilevamento dei punti di cambiamento (*change points*) trova i confini tra regimi, che possono indicare inizio o fine di un intervallo anomalo. Un confine può anche separare due regimi nominali.

#plate("Lesson 13/Pics/lecture13-p43-point-vs-change-detection.png", "Il grafico in alto etichetta le singole osservazioni. Quello in basso segna i cambiamenti ai confini degli intervalli.", width: 80%, height: 62mm)

Abbina ogni tempo di cambiamento rilevato $hat(t)_i$ a un tempo di riferimento $t_i$ prima di riassumere gli errori. Per le $m$ coppie, $e_i=hat(t)_i-t_i$ è positivo per un rilevamento in ritardo e negativo per uno in anticipo.

#gridtable((1.05fr, 1.18fr, 1.77fr), ([Metrica], [Formula], [Che cosa misura]),
  [MAE], [$frac(1,m) sum_i |e_i|$], [Ampiezza media dell’errore, a prescindere dal segno.],
  [MSD], [$frac(1,m) sum_i e_i$], [Errore medio con segno. Anticipi e ritardi possono compensarsi.],
  [MSE], [$frac(1,m) sum_i e_i^2$], [Errore quadratico medio. Dà più peso agli errori grandi.],
  [RMSE], [$sqrt("MSE")$], [Sintesi dell’errore quadratico nelle stesse unità di tempo dei rilevamenti.],
)

- Il ritardo medio di rilevamento (ADD) fa la media dei ritardi secondo una regola di allarme specificata. Sugli stessi eventi abbinati, coincide con la MAE se tutti gli errori sono ritardi.
- Per intervalli anomali, NAB premia avvisi più precoci entro una finestra e penalizza falsi allarmi e finestre mancate.
- L’indice di Rand è la frazione di tutte le coppie di istanti che entrambe le segmentazioni raggruppano o tengono separate.

= Esercizi svolti

== Local Outlier Factor <lof>

#let feature-plot(points, target) = block(
  width: 145pt, height: 140pt, breakable: false,
  {
    let x(i) = 20pt + i * 18pt
    let y(i) = 7pt + (6 - i) * 18pt
    for i in range(7) {
      place(top + left, dx: x(i), dy: y(6), line(end: (0pt, 108pt), stroke: 0.45pt + border))
      place(top + left, dx: x(0), dy: y(i), line(length: 108pt, stroke: 0.45pt + border))
      place(top + left, dx: x(i) - 2pt, dy: y(0) + 4pt, text(size: 7pt, str(i)))
      place(top + left, dx: x(0) - 9pt, dy: y(i) - 4pt, text(size: 7pt, str(i)))
    }
    place(top + left, dx: x(0), dy: y(6), rect(width: 108pt, height: 108pt, stroke: 0.7pt + blue))
    place(top + left, dx: x(3) - 3pt, dy: y(0) + 13pt, text(size: 9pt, [$x_1$]))
    place(top + left, dx: 0pt, dy: y(3) - 5pt, text(size: 9pt, [$x_2$]))
    for (i, (a, b)) in points.enumerate() {
      let n = i + 1
      place(
        top + left, dx: x(a) - 7pt, dy: y(b) - 7pt,
        circle(
          radius: 7pt,
          fill: if n == target { rgb("#9dc5ef") } else { pale },
          stroke: 0.75pt + blue,
          align(center + horizon, text(size: 8pt, str(n))),
        ),
      )
    }
  },
)

=== Esercizio 2.1

Calcola il punteggio di anomalia del punto 6 con $k=2$ usando la distanza euclidea. Contano tutti i punti alla distanza del secondo vicino, quindi il punto 6 ha tre vicini anche con $k=2$.

#flow([Distanza dal k-esimo vicino], [Elenca i vicini entro la distanza], [Calcola la densità], [Confronta le densità])

#grid(
  columns: (0.95fr, 2.05fr), gutter: 9pt, align: horizon,
  feature-plot(((3, 3), (4, 1), (1, 4), (3, 5), (5, 5), (1, 1)), 6),
  gridtable((0.7fr, 1.05fr, 1.3fr), ([Punto], [$d_2$], [Vicini]),
    [6], [3], [1, 2, 3],
    [1], [$sqrt(5)$], [2, 3, 4],
    [2], [3], [1, 6],
    [3], [$sqrt(5)$], [1, 4],
    [4], [2], [1, 5],
  ),
)

La *distanza di raggiungibilità* da $i$ al vicino $j$ usa la $k$-distanza $d_(k)(j)$ del vicino. La densità di raggiungibilità locale è l’inverso della distanza di raggiungibilità media.

$ r_(k)(i,j)=max(d(i,j), d_(k)(j)), quad "LRD"_(k)(i)=frac(|N_(k)(i)|, sum_(j in N_(k)(i)) r_(k)(i,j)). $

- Per il punto 6, le distanze di raggiungibilità sono $sqrt(8)$, 3 e 3, quindi $"LRD"_(2)(6) = 3/(sqrt(8)+6) approx 0.3398$.
- Lo stesso calcolo dà 0.4146, 0.3820 e 0.4472 per i punti 1, 2 e 3, rispettivamente.

$ "LOF"_(k)(i)=frac(1, |N_(k)(i)|) sum_(j in N_(k)(i)) frac("LRD"_(k)(j), "LRD"_(k)(i)), quad "LOF"_(2)(6) approx 1.22. $

Il punto 6 ha densità locale più bassa dei suoi vicini, quindi il punteggio supera 1. Un punteggio vicino a 1 indica densità comparabili. La soluzione del corso riporta 1.21 perché arrotonda le densità intermedie. Con i valori completi si ottiene circa 1.22.

#text(size: 9pt)[Grafico e dati provengono dall’esercizio 2.1 della dispensa del corso (pp. 8–9).]

== Isolation Forest

=== Esercizio 3.1

Costruisci due alberi di isolamento e calcola quante suddivisioni sulle caratteristiche servono a isolare il punto 5 in ciascuno. L’esercizio dà una profondità attesa di 1.7 per il calcolo del punteggio.

#grid(
  columns: (0.95fr, 2.05fr), gutter: 9pt, align: horizon,
  feature-plot(((3, 3), (4, 1), (1, 4), (3, 5), (5, 5)), 5),
  gridtable((0.6fr, 1.95fr, 0.68fr), ([Albero], [Percorso del punto 5], [Profondità]),
    [1], [$x_1 > 4.5$ lascia subito il solo punto 5.], [1],
    [2], [$x_2 > 4.5$ lascia i punti 4 e 5. Poi $x_1 > 4$ lascia solo il punto 5.], [2],
  ),
)

- Nei rami rimanenti dell’albero 1, separa al valore $x_2=4.5$ per isolare il punto 4, a $x_1=2$ per isolare il punto 3 e a $x_2=2$ per dividere i punti 1 e 2.
- Nel ramo inferiore dell’albero 2, separa a $x_1=2$ per isolare il punto 3 e a $x_2=2$ per dividere i punti 1 e 2.

La profondità media è $(1+2)/2 = 1.5$. Normalizzando con la profondità attesa data nell’esercizio, si ottiene questo punteggio.

$ s(5)=2^(-1.5/1.7) approx 0.5425. $

Il punteggio cresce quando il percorso si accorcia. Qui 0.5 corrisponde alla profondità attesa, quindi il valore più alto indica che il punto 5 si isola prima del previsto. La soglia per segnalare casi reali dipende dall’implementazione e dal compito.

#text(size: 9pt)[Grafico e dati provengono dall’esercizio 3.1 della dispensa del corso (pp. 15–18). La tabella finale dei punteggi usa 0.5 come riferimento.]

== Ripasso e domande aperte <recall>

Scegli 15 domande varie dal quiz e prova a rispondere a due quesiti senza consultare gli appunti. Quando correggi, rivedi anche le risposte corrette date per intuito.

#gridtable((1.14fr, 2.86fr), ([Domanda aperta], [Struttura della risposta]),
  [Gestione delle prove], [Quattro fasi → IRS, DEFR, DES e FLM → stato di accensione e perimetro → hash, copia master e custodia.],
  [IDS], [Scopo → HIDS, NIDS e ibridi → criteri di attivazione → falsi positivi, visibilità e riscontri.],
  [Tracce della fotocamera], [Ottica, CFA, sensore e codifica → stima e confronto della PRNU → tracce del modello e del singolo sensore → limiti.],
  [Rilevamento delle anomalie], [Tipi e WDAD → condizioni di apprendimento e scelta del metodo → metriche, soglia e compromessi.],
)

Per allenarti con i calcoli, alterna Dempster–Shafer A.5/A.6, LOF 2.1 e Isolation Forest 3.1. In ogni caso, chiudi spiegando che cosa significa il risultato per il problema.
