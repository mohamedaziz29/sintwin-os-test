# Sintwin OS - Memory Model

## Obiettivo

La Memoria Storica di Sintwin OS serve a trasformare documenti, email, chat, file, immagini e video in conoscenza aziendale interrogabile.

Non vogliamo salvare solo file.
Vogliamo salvare eventi, decisioni, persone, relazioni e attività future.

---

## 1. Evento

Un evento è qualsiasi cosa rilevante accaduta nella storia aziendale.

Esempi:
- email ricevuta da un fornitore
- messaggio WhatsApp con un socio
- nuovo listino prezzi
- contratto firmato
- pagamento effettuato
- decisione presa
- riunione
- idea strategica
- promessa fatta
- attività da fare

Campi principali:
- id
- data
- titolo
- descrizione
- tipo_evento
- fonte
- persone_coinvolte
- aziende_coinvolte
- documenti_collegati
- decisioni
- attività_future
- livello_importanza

---

## 2. Persona

Una persona può essere:
- fornitore
- socio
- cliente
- consulente
- dipendente
- creator
- investitore

Campi principali:
- nome
- cognome
- azienda
- ruolo
- email
- telefono
- note
- relazione_con_sintwin

---

## 3. Azienda

Esempi:
- Irontech
- Real Lady
- Sigafun
- Google
- OpenAI
- fornitori
- clienti
- partner

Campi principali:
- nome
- categoria
- paese
- referente_principale
- note
- storico_rapporti

---

## 4. Documento

Un documento può essere:
- PDF
- Excel
- Word
- CSV
- contratto
- fattura
- listino
- catalogo
- email esportata
- chat esportata

Campi principali:
- nome_file
- percorso_drive
- tipo_file
- data_documento
- fonte
- contenuto_estratto
- eventi_collegati
- persone_collegate
- aziende_collegate

---

## 5. Decisione

Una decisione è un fatto importante che cambia una strategia o un'azione.

Esempi:
- scegliere un fornitore
- accettare un prezzo
- modificare un contratto
- approvare una campagna marketing
- rimandare un pagamento
- creare un nuovo prodotto

Campi principali:
- data
- decisione
- motivo
- persone_coinvolte
- conseguenze
- documenti_collegati

---

## 6. Attività futura

Una attività futura è qualcosa da fare.

Esempi:
- rispondere a Cindy
- pagare spedizione
- confrontare listino
- caricare nuovi prodotti
- preparare post Instagram
- contattare investitore

Campi principali:
- titolo
- descrizione
- scadenza
- priorità
- responsabile
- stato
- evento_origine

---

## 7. Timeline

La timeline collega tutti gli eventi in ordine cronologico.

Esempio:

Irontech
- primo contatto
- primo listino
- primo ordine
- problema pagamento
- spedizione
- Expo Shenzhen
- nuovo catalogo

---

## 8. Ricerca semantica

Qdrant verrà usato per trovare informazioni anche quando la domanda non contiene le stesse parole dei documenti.

Esempio:
Domanda:
"Quando abbiamo parlato della bambola con AI?"

Il sistema potrà trovare:
- email
- chat
- listini
- note
- PDF
dove si parla di AI, anche con parole diverse.

---

## 9. Obiettivo finale

Sintwin OS dovrà rispondere a domande come:

- Cosa è successo con Irontech negli ultimi mesi?
- Quali accordi abbiamo preso con Cindy?
- Quali pagamenti sono ancora aperti?
- Quali promesse abbiamo fatto ai soci?
- Quali documenti parlano della linea Real Lady?
- Quali attività devo fare questa settimana?
