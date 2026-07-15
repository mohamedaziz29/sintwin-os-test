# Sintwin OS - Master Plan

## Obiettivo

Sintwin OS è il sistema operativo aziendale di Sintwin.

L'obiettivo è permettere a Ivan di comunicare con una sola AI centrale, capace di gestire clienti, documenti, memoria, social, email, sito, app, fornitori e automazioni.

Ivan deve dare un input unico.
Il sistema deve decidere cosa fare.

---

## Architettura definitiva

### 1. CEO AI

Interfaccia centrale.

Compiti:
- ricevere istruzioni da Ivan
- decidere quale modulo usare
- coordinare gli agenti
- generare report
- segnalare priorità

---

### 2. Memory Engine

Memoria aziendale.

Compiti:
- importare PDF, Word, Excel, email, chat e note
- estrarre persone, aziende, eventi, decisioni e attività
- salvare dati in PostgreSQL
- indicizzare contenuti in Qdrant
- costruire la Knowledge Timeline

---

### 3. Communication Hub

Canali collegati alla stessa AI.

Canali previsti:
- WhatsApp Business
- Instagram
- Facebook Messenger
- Telegram
- Email
- Chat sito
- App Sintwin
- Rubrica / contatti

Regola:
Tutti i canali devono parlare con lo stesso cervello AI e con la stessa memoria.

---

### 4. CRM

Database clienti e lead.

Compiti:
- riconoscere clienti su canali diversi
- salvare nome, telefono, email, social, preferenze
- ricordare conversazioni e richieste
- generare follow-up
- segnalare clienti caldi

---

### 5. Agent System

Agenti previsti:
- CEO Agent
- Marketing Agent
- Sales Agent
- Customer Care Agent
- Supplier Agent
- Finance Agent
- Social Media Agent
- Content Creator Agent
- Legal / Admin Agent

Ogni agente deve avere:
- ruolo preciso
- memoria accessibile
- limiti operativi
- output verificabile

---

### 6. Automation Engine

n8n è il motore operativo.

Compiti:
- ricevere eventi dai canali
- inviare richieste all'AI
- salvare dati nei database
- mandare notifiche
- creare attività
- pubblicare contenuti
- generare report

---

## Stack tecnico attuale

- VPS Hetzner
- Docker
- Docker Compose
- Caddy HTTPS
- Open WebUI
- n8n
- PostgreSQL
- Qdrant
- Google Drive tramite rclone
- OpenAI API

---

## Regole di progetto

1. Non creare workflow duplicati.
2. Ogni workflow deve avere un nome standard.
3. Ogni dato deve essere classificato prima di entrare in memoria.
4. I file pesanti restano su Google Drive.
5. Il server non deve copiare tutto il Drive.
6. Ogni modifica va documentata.
7. Ogni servizio deve avere backup o volume persistente.
8. Ivan deve interagire con una sola AI centrale.
9. I canali devono essere moduli collegati, non chatbot separati.
10. L'architettura non va cambiata senza motivo forte.

---

## Naming workflow n8n

- MEM - ...
- CRM - ...
- COM - ...
- CEO - ...
- MKT - ...
- SALES - ...
- SUP - ...
- FIN - ...
- SOCIAL - ...
- SYS - ...

---

## Roadmap

### Fase 1 - Core
Stato: quasi completata

- Open WebUI
- n8n
- PostgreSQL
- Qdrant
- Google Drive
- OpenAI

---

### Fase 2 - Memory Engine

Obiettivo:
creare il primo workflow stabile che importa un documento e lo trasforma in memoria.

Output:
- documento salvato
- evento creato
- persone estratte
- aziende estratte
- decisioni estratte
- attività future estratte
- contenuto indicizzato

---

### Fase 3 - CRM

Obiettivo:
creare database clienti e lead.

---

### Fase 4 - Communication Hub

Ordine canali:
1. WhatsApp Business
2. Instagram
3. Facebook Messenger
4. Email
5. Telegram
6. Chat sito
7. App Sintwin

---

### Fase 5 - CEO AI

Obiettivo:
Ivan comunica con una sola AI centrale.

---

## Knowledge Timeline

Ogni evento importante deve essere trasformato in una riga temporale.

Esempio:

Data:
Persone:
Aziende:
Fonte:
Evento:
Decisioni:
Attività future:
Documenti collegati:
Importanza:

---

## Principio guida

Sintwin OS non deve essere un insieme di automazioni scollegate.

Deve essere un unico sistema operativo aziendale con memoria, canali, agenti e automazioni integrate.
