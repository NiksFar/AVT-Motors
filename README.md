# AVT Motors 🚗

AVT Motors ist ein Konzept für eine iOS-App eines Autohauses bzw. Kfz-Servicecenters.

Die Idee ist, Kundinnen und Kunden eine zentrale Anwendung zu bieten, in der sie ihre Fahrzeuge verwalten, Servicetermine vereinbaren, nach Ersatzteilen suchen und das Servicecenter kontaktieren können.

Das Projekt basiert auf meiner eigenen Idee und auf meiner praktischen Erfahrung im Automotive-Bereich. Es wird als eigenständiges Abschlussprojekt im Rahmen der iOS-App-Entwicklung umgesetzt.

---

## 💡 Konzept

Die Anwendung ist rund um das Fahrzeug des Kunden aufgebaut.

Ein Benutzer kann sein Fahrzeug hinzufügen und anschließend verschiedene Funktionen rund um Wartung, Service und Ersatzteile nutzen.

Der erste Konzeptentwurf umfasst folgende Hauptbereiche:

- 🚗 My Autos
- 🔧 Spare Parts
- 🛠 Service
- 📞 Contacts
- ⚙️ Settings

Die einzelnen Funktionen werden im Laufe der Entwicklung schrittweise umgesetzt und bei Bedarf weiterentwickelt.

---

## 📱 Hauptfunktionen

### My Autos

Verwaltung der eigenen Fahrzeuge.

- Fahrzeug hinzufügen
- Fahrzeuginformationen anzeigen
- VIN-Nummer
- Kennzeichen
- Marke und Modell
- Fahrzeug bearbeiten oder löschen

### Spare Parts

Suche und Informationen zu Ersatzteilen.

- Ersatzteile suchen
- Informationen zu einem Ersatzteil anzeigen
- Ersatzteil über Teilenummer oder Bezeichnung finden
- Kompatibilität mit einem Fahrzeug prüfen

Die Daten werden zunächst mit Mock-Daten umgesetzt. Im weiteren Projektverlauf soll geprüft werden, ob eine geeignete kostenlose externe API für Ersatzteil- oder Fahrzeugdaten integriert werden kann.

### Service

Interaktion mit dem Servicecenter.

- Fahrzeug auswählen
- Serviceart auswählen
- Termin auswählen
- Servicetermin erstellen
- Kommende Termine anzeigen

Mögliche Servicearten:

- Reparatur
- Wartung
- Garantiefall
- Technischer Service

### Contacts

Kontaktinformationen des Autohauses bzw. Servicecenters.

- Telefonnummer
- E-Mail
- Adresse
- Öffnungszeiten

### Settings

Grundlegende Benutzer- und App-Einstellungen.

- Persönliche Informationen
- Benachrichtigungen
- App-Einstellungen

---

## 🏗️ Architektur

Die Anwendung wird mit der **MVVM-Architektur** entwickelt.

Die Projektstruktur wird unter anderem folgende Bereiche enthalten:

- Models
- Views
- ViewModels
- Services

Die genaue Struktur kann sich während der Entwicklung weiterentwickeln.

---

## 💾 Daten & Technologien

Das Projekt wird mit modernen Apple-Technologien entwickelt.

### Technologien

- Swift
- SwiftUI
- SwiftData
- Firebase
- URLSession
- Xcode

### Daten

**SwiftData** wird für die lokale Speicherung der App-Daten und die Beziehungen zwischen den Modellen verwendet.

**Firebase** ist für die Benutzerregistrierung und Authentifizierung vorgesehen.

Für externe Daten ist eine asynchrone **API-Anbindung mit URLSession** geplant. Die konkrete API wird im Laufe der Entwicklung ausgewählt.

---

## 🔄 Beispiel für einen Benutzerablauf

Ein möglicher Ablauf für die Buchung eines Servicetermins:

My Autos
↓
Fahrzeug auswählen
↓
Service
↓
Serviceart auswählen
↓
Termin auswählen
↓
Termin erstellen
↓
Termindetails

---

## 🚀 Ausblick

Die erste Version bildet die grundlegende Idee der Anwendung ab.

Mögliche zukünftige Erweiterungen:

- Benutzerregistrierung und Authentifizierung
- Servicehistorie
- Push-Benachrichtigungen
- Erinnerungen für Wartungen
- Erweiterte Ersatzteilsuche
- Ersatzteilbestellung
- Mehrere Servicecenter
- Kommunikation mit dem Servicecenter
- Weitere API-Integrationen

Diese Funktionen stellen mögliche Erweiterungen dar und müssen nicht vollständig in der ersten Version umgesetzt werden.

---

