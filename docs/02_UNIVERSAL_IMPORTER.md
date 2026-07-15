# 02 - UNIVERSAL IMPORTER

Versione: 1.0

## Obiettivo

Universal Importer è il punto di ingresso unico di Sintwin OS.

Tutto ciò che entra nel sistema deve passare da qui prima di essere inviato al Memory Engine.

---

## Fonti dati

Universal Importer riceve dati da:

- WhatsApp Business
- Instagram
- Facebook Messenger
- Telegram
- Email
- Chat sito web
- App Sintwin
- Google Drive
- Upload manuale
- API esterne

---

## Regola principale

Ogni canale può avere un formato diverso.

Universal Importer deve trasformare tutto nello stesso formato standard.

---

## Formato standard

Ogni input viene convertito in:

- source_channel
- source_id
- sender_name
- sender_contact
- received_at
- content_type
- content_text
- file_url
- file_name
- file_type
- language
- raw_payload

---

## Esempi

### WhatsApp

Un messaggio WhatsApp diventa:

- source_channel: whatsapp
- sender_name: cliente
- sender_contact: numero telefono
- content_type: message
- content_text: testo messaggio

---

### Instagram

Un DM Instagram diventa:

- source_channel: instagram
- sender_name: profilo Instagram
- sender_contact: username
- content_type: message
- content_text: testo messaggio

---

### PDF da Google Drive

Un PDF diventa:

- source_channel: google_drive
- sender_name: sistema
- content_type: document
- file_name: nome file
- file_type: pdf
- file_url: percorso Drive

---

## Output

Universal Importer produce sempre un oggetto standardizzato.

Questo oggetto viene inviato al Memory Engine.

---

## Responsabilità

Universal Importer NON deve decidere cosa fare.

Universal Importer deve solo:

1. ricevere dati;
2. normalizzarli;
3. validarli;
4. inviarli al Memory Engine.

---

## Non responsabilità

Universal Importer non deve:

- rispondere ai clienti;
- prendere decisioni;
- classificare il contenuto;
- aggiornare il CRM;
- creare attività.

Queste funzioni appartengono al Memory Engine, al CEO AI o agli agenti.

---

## Principio tecnico

Ogni sorgente avrà un piccolo workflow dedicato.

Esempi:

- IMP - WhatsApp
- IMP - Instagram
- IMP - Email
- IMP - Google Drive
- IMP - Website Chat

Tutti questi workflow invieranno i dati allo stesso workflow centrale:

MEM - Process Input

---

## Obiettivo finale

Aggiungere un nuovo canale non deve richiedere di modificare la memoria.

Deve bastare creare un nuovo workflow di ingresso che converta i dati nel formato standard.
