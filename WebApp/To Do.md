- Maven -> Applicare anche il tutorial su Readme e compilae report
- TomCat
- Postres
- Container:
	- Salvare il database
	- usare manager (pgAdmin?) -> da chiedere al tutor qua o nel container di TomCat

----------

- DAO: un file per ogni metodo 
- BL: business logic usando il DAO, classi + servlet
- JavaDoc
- Log

---

dopo un commit, questo deve essere stato dei membri e approvato da tutti (?) i membri

1. separare il 3 tabelle i permessi, ferie e malattie
	1. ora è una tabella unica, 
2. Inserire tabelle per notifiche:
	1. Dare la possibilità di inerire notifiche in base al ruolo
	2. Dare la possibilità di inerire notifiche di sola lettura/adesione
		1. Id
		2. VisibilePerRuolo (IdRuolo)
		3. 
3. Notifiche lette
	1. IdNotifica
	2. VisibilePerRuolo (IdUtente)
	3. Data
	4. DataAdesione
	5. HaAderito
	6. Oggetto
	7. Corpo
	8. RichiedeAdesione
	9. NumeroAdesioniMassime

in tabella utenti: data creazione utenti