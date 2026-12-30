# TODO – People identification from gaming patterns (BEACON, tastiera + hardware)

Dati: `BEACON-Keyboard/` (79 CSV, 28 partecipanti) e `BEACON-Hardware/` (78 JSON).
Lavoro singolo, Python. Consegna: codice + presentazione.

## Fase 1 – Preparazione

- [x] **1. Setup progetto.** `.venv`, `requirements.txt` (torch rimandato al passo 13), `pyproject.toml` (pacchetto `beacon` in modalità editable), cartelle `src/beacon/`, `tests/`, `notebooks/`, `results/`, `SEED = 42` in `config.py`.
- [x] **2. Caricamento dati.** `beacon.data.load_keyboard()`: un DataFrame con una riga per pressione, ordinato per tempo di pressione (i file sono in ordine di rilascio). `_part02` di P006/S001 è un segmento separato. Controlla che ID nel file e nel nome coincidano.
- [x] **3. Pulizia.** `beacon.data.clean_keyboard()`: esclude P003/S014 e S015, scarta durate ≤ 0 (533) e duplicati esatti (150), segnala senza rimuovere le pressioni più lunghe di 30 s (1176). Risultato: 497.459 righe grezze → 496.763 pulite, 77 segmenti, 28 partecipanti. Report per segmento in `results/cleaning_report.csv`. Resta da fare: scegliere come trattare le pressioni lunghe nelle feature (passo 10). `Consecutive Keys` non si usa: vedi passo 4.
- [x] **4. Significato delle colonne.** `python -m beacon.checks` (risultati in `results/checks.txt`). `Polling Rate` è un intervallo di tempo dall'ultima pressione (coincide con il gap down-down nell'80% circa dei casi), non una frequenza hardware. Nei JSON non c'è nessun campo di polling. `Consecutive Keys` è un insieme di tasti tenuti premuti con voci rimaste dal passato: affidabile solo al 33%, quindi lo ricalcolo dai timestamp. Il paper (arXiv 2605.10867) non definisce la colonna, ma descrive il logger come registrazione di "inter-key latencies", coerente con quanto trovato; conferma anche che DPI e polling rate del mouse non sono stati registrati.
- [x] **4b. Lettura del paper.** Riferimenti per il confronto (28 classi, caso casuale 3,6%): solo tastiera, miglior risultato 36,2% accuracy ed EER 11,5% (TMWF, finestra 45 s); mouse 63,2%; mouse + tastiera 70,8% ed EER 4,3% (Var-CNN, 60 s). Finestre 10/30/45/60 s, split cronologico 80/10/10, una sola esecuzione senza barre d'errore, nessuno split per sessione: i loro numeri non sono direttamente confrontabili con i miei. Le loro 33 feature (13 sulla tastiera) sono il punto di partenza del passo 10.

## Fase 2 – Esplorazione

- [x] **5. EDA tastiera.** Sessioni e righe per persona, durata delle sessioni, tasti più usati, distribuzione di dwell time e di intervallo tra tasti. Salva le figure per le slide.
- [x] **6. Tabella hardware.** Estrai dai JSON una riga per sessione (OS, processore, RAM, monitor, nomi tastiera) e uniscila ai dati tastiera con `participant_id` + `session_id`. Conta quante configurazioni diverse ha ogni partecipante.

## Fase 3 – Protocollo di valutazione

- [ ] **7. Split train/test.** Per sessione, quindi il test usa partite mai viste. Per chi ha una sola sessione, split temporale (primo 70% train, ultimo 30% test) con un buco tra i due per evitare finestre sovrapposte. Giustificalo nelle slide.
- [ ] **8. Bilanciamento.** Numero uguale di finestre per persona (campionamento). Metriche: macro-F1, accuracy bilanciata, top-k. Dichiara chi viene scartato per dati insufficienti (per esempio P014).
- [ ] **9. Finestre.** Taglia ogni segmento in finestre (per esempio 30 s o 200 tasti) con sovrapposizione. Parametrizza la lunghezza, perché serve per l'ablation.

## Fase 4 – Modelli

- [ ] **10. Feature a mano.** Dwell time (media, deviazione, percentili), intervalli down-down e up-down, frequenze dei tasti (WASD, space, ctrl), digrammi frequenti, velocità di digitazione e burst. Includi le 13 feature tastiera del paper (conteggio e frequenza tasti, tasti distinti, WASD, tasti abilità q/e/r/f/x/c/z, modificatori, media e deviazione del dwell, media e deviazione dell'intervallo tra tasti, quota di pressioni sotto 50 ms, intensità d'azione) per avere un confronto diretto. Il paper esclude dwell fuori da 0–5000 ms.
- [ ] **11. Baseline.** Random Forest e SVM sulle feature a mano. Risultati con macro-F1 e matrice di confusione.
- [ ] **12. Feature spettrali.** Converti i tempi in un segnale (per esempio eventi o dwell time ricampionati nel tempo) e calcola FFT o spettrogramma per finestra.
- [ ] **13. Modello sullo spettro.** Prima RF/SVM sulle FFT, poi una piccola CNN sugli spettrogrammi. Stesso protocollo, stessi split e stessi seed della baseline.

## Fase 5 – Esperimenti (parte originale)

- [ ] **14. Confronto principale.** Feature a mano contro feature spettrali, sullo stesso protocollo. Ripeti con più seed e riporta media e deviazione.
- [ ] **15. Esperimento hardware.** Tastiera sola contro tastiera + hardware. Misura quanto l'hardware è una scorciatoia (il modello riconosce la macchina invece della persona). Atteso un effetto limitato: i 78 JSON hanno solo 16 configurazioni distinte, e le due configurazioni da laboratorio sono condivise da 11 e 14 partecipanti. Solo 4 partecipanti hanno hardware esclusivamente proprio.
- [ ] **16. Ablation sulla finestra.** Accuracy in funzione della lunghezza della finestra: quanto gioco serve per identificare una persona?
- [ ] **17. (Opzionale) Verifica.** Se resta tempo: FAR, FRR, EER e curva DET con utenti sconosciuti (open-set).

## Fase 6 – Consegna

- [ ] **18. Risultati.** Tabelle e grafici finali, discussione degli errori (chi viene confuso con chi) e dei limiti: pochi partecipanti, un solo gioco, sessioni uniche.
- [ ] **19. README e fonti.** Istruzioni per eseguire il codice dall'inizio alla fine. Citazioni: dataset BEACON, BEACON-Logger, paper arXiv 2605.10867, letteratura su keystroke dynamics. I dati non vanno ridistribuiti (licenza CC BY-NC e accesso su richiesta).
- [ ] **20. Presentazione.** Slide su: problema, dataset, protocollo e motivazione dello split, metodi, risultati, limiti, fonti. Prepara le risposte sulle scelte (perché split per sessione, perché macro-F1).

## Dipendenze

2 → 3 → 4 → 5. Il punto 6 dipende da 2. I punti 7–9 vanno fatti prima di 10–13. I punti 14–16 dipendono da 11 e 13. Il punto 17 si fa solo se resta tempo.
