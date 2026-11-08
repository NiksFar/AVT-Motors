# AVT Motors 🚗

AVT Motors ist eine iOS-App für die Fahrzeug- und Serviceverwaltung. Nutzerinnen und Nutzer können ihre Fahrzeuge verwalten, Wartungen im Blick behalten, Ersatzteile suchen und Servicetermine buchen.

Das Projekt basiert auf meiner eigenen Idee und meiner praktischen Erfahrung im Automotive-Bereich. Es wurde als eigenständiges Abschlussprojekt im Rahmen meiner Weiterbildung in der iOS-App-Entwicklung umgesetzt.

---

## 💡 Konzept

Im Mittelpunkt der Anwendung steht das Fahrzeug mit seinen Daten, Wartungen und Serviceterminen. Die App verbindet die lokale Fahrzeugverwaltung mit einer externen Ersatzteilsuche und einer Terminbuchung über Firebase.

Die Anwendung ist in fünf Hauptbereiche aufgeteilt:

- 📊 Übersicht
- 🚗 Fahrzeuge
- 🔧 Ersatzteile
- 🛠 Service
- ⚙️ Einstellungen

Die Benutzeroberfläche verwendet ein einheitliches Dark-Mode-Design mit eigenen Farben und wiederverwendbaren SwiftUI-Komponenten.

---

## 📱 Hauptfunktionen

### Übersicht

Fahrzeuge und Wartungsbedarf auf einen Blick.

- Fahrzeugdaten und aktuellen Kilometerstand anzeigen
- Nächste geplante Wartung und verbleibende Kilometer anzeigen
- Wartungsstatus durch Farben und eine Fortschrittsanzeige darstellen
- Bestehende Servicetermine einsehen

### Fahrzeuge

Verwaltung der eigenen Fahrzeuge und ihrer Servicehistorie.

- Fahrzeuge hinzufügen, bearbeiten und löschen
- Marke, Modell, Baujahr, VIN und Kennzeichen erfassen
- Kilometerstand und individuelles Wartungsintervall festlegen
- Fahrzeugfoto aus der Fotomediathek auswählen
- Fahrzeugdetails und Servicehistorie anzeigen
- Durchgeführte Wartungen mit Datum, Werkstatt und Kilometerstand dokumentieren

Die Servicehistorie unterscheidet zwischen dem geplanten Wartungskilometerstand und dem tatsächlichen Kilometerstand bei der Durchführung. Dokumentierte Wartungen werden bei der Berechnung der nächsten planmäßigen Wartung berücksichtigt.

### Ersatzteile

Ersatzteilsuche über eine externe API.

- Ersatzteile anhand einer Artikelnummer suchen
- Separate OEM-Suche über Originalteilenummern verwenden
- Suchergebnisse mit Produktname, Hersteller und Artikelnummer anzeigen
- Produktdetails und verfügbare Produktbilder ansehen
- Ersatzteile als Favoriten speichern und wieder entfernen

### Service

Buchung und Verwaltung von Serviceterminen.

- Benutzerkonto erstellen, anmelden und abmelden
- Verfügbare Termine aus Cloud Firestore laden
- Fahrzeug, Serviceart und Termin auswählen
- Optional einen Kommentar zur Buchung hinzufügen
- Eigene Buchungen und ihren Status einsehen
- Statusänderungen automatisch aktualisieren
- Zukünftige, noch nicht abgeschlossene Buchungen stornieren
- Abgeschlossene Inspektionen bestätigen und in der lokalen Servicehistorie speichern

Die Buchungsstatus sind **pending**, **confirmed** und **completed**. Die werkstattseitige Bestätigung und der Abschluss eines Termins erfolgen im Projekt über die Firebase Console.

### Einstellungen & Kontakt

Benutzerinformationen und Kontakt zum Servicecenter.

- E-Mail-Adresse des angemeldeten Kontos anzeigen
- Anzeigenamen lokal speichern
- Vom Benutzerkonto abmelden
- Telefonnummer, E-Mail-Adresse, Adresse und Öffnungszeiten anzeigen
- Telefon- und E-Mail-App öffnen
- Route zum Servicecenter mit Apple Maps planen

---

## 🏗️ Architektur

Die Anwendung basiert auf **MVVM (Model–View–ViewModel)**. Repositories und Services kapseln den Zugriff auf Firebase und die externe Ersatzteil-API.

| Bereich | Aufgabe |
| --- | --- |
| Models | Datenmodelle für Fahrzeuge, Wartungen, Ersatzteile und Termine |
| Views | Benutzeroberfläche mit SwiftUI |
| ViewModels | Verwaltung des UI-Zustands und der Anwendungslogik |
| Repositories / Services | Datenzugriff und Kommunikation mit externen Diensten |
| AVTTheme | Gemeinsame Farben und UI-Stile |

---

## 💾 Daten & Technologien

### Technologien

- **Swift & SwiftUI** – Entwicklung der App und Benutzeroberfläche
- **SwiftData** – lokale Speicherung und Modellbeziehungen
- **Firebase Authentication** – Registrierung und Anmeldung
- **Cloud Firestore** – verfügbare Termine, Buchungen und Statusänderungen
- **URLSession & async/await** – asynchrone API-Anfragen
- **PhotosPicker & AsyncImage** – Fahrzeugfotos und Produktbilder
- **MapKit / Apple Maps** – Adresse und Routenplanung
- **SF Symbols** – Icons
- **Xcode** – Entwicklungsumgebung

### Daten

**SwiftData** speichert Fahrzeuge, Servicehistorie und Ersatzteil-Favoriten lokal auf dem Gerät.

**Firebase Authentication** verwaltet die Benutzeranmeldung. **Cloud Firestore** speichert verfügbare Servicetermine und Buchungen. Änderungen werden über Listener geladen; Buchung und Stornierung werden mit Transaktionen verarbeitet.

Die **externe REST-API** liefert die Ergebnisse der Artikelnummern- und OEM-Suche.

---

## 🔄 Beispiel für einen Benutzerablauf

1. Ein Fahrzeug mit Kilometerstand und Wartungsintervall hinzufügen.
2. Den Wartungsstatus in der Übersicht prüfen.
3. Anmelden und einen verfügbaren Servicetermin auswählen.
4. Fahrzeug und Serviceart festlegen und den Termin buchen.
5. Den Buchungsstatus im Servicebereich verfolgen.
6. Nach Abschluss einer Inspektion die Wartung bestätigen.
7. Den gespeicherten Eintrag in der Servicehistorie ansehen.
