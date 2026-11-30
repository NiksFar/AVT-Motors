# AVT Motors

An iOS fleet maintenance and service management app built with SwiftUI, SwiftData, Firebase and MVVM.

## Overview

AVT Motors is an independently developed final project from my iOS development training. Based on my own idea and professional experience in the automotive industry, it explores how fleet operators can manage vehicles, track maintenance, find spare parts and book service appointments in one application.

The app combines local vehicle management, an external spare parts REST API and a Firebase-based booking workflow. It features a consistent dark interface with reusable SwiftUI components and German-language UI.

## Screenshots

### Fleet & Maintenance

<p align="center">
  <img src="Screenshots/01-dashboard.png" width="230" alt="Maintenance dashboard">
  <img src="Screenshots/02-vehicle-details.png" width="230" alt="Vehicle details">
  <img src="Screenshots/03-add-vehicle.png" width="230" alt="Add vehicle">
</p>

### Spare Parts Search

<p align="center">
  <img src="Screenshots/04-spare-parts.png" width="230" alt="Spare parts overview">
  <img src="Screenshots/05-article-search.png" width="230" alt="Article number search">
  <img src="Screenshots/06-oem-search.png" width="230" alt="OEM search results">
</p>

### Service Booking

<p align="center">
  <img src="Screenshots/07-service-calendar.png" width="230" alt="Service calendar">
  <img src="Screenshots/08-booking-form.png" width="230" alt="Booking form">
  <img src="Screenshots/09-appointment-details.png" width="230" alt="Appointment details">
</p>

## Key Features

### Fleet Management & Maintenance

- Add, edit and delete vehicles with individual maintenance intervals.
- Manage vehicle information, mileage, VIN, registration number and photos.
- Track upcoming maintenance through color-coded statuses and progress indicators.
- View upcoming service appointments and appointment history.
- Document completed maintenance with date, workshop and actual mileage.

### Spare Parts

- Search an external REST API by article number or OEM number.
- Display product information, manufacturers and available images.
- Save and remove spare parts favorites locally.

### Service Booking

- Register, sign in and sign out using Firebase Authentication.
- Load available appointment slots from Cloud Firestore.
- Select a vehicle, service type and appointment, with an optional comment.
- Track booking status updates through Firestore listeners.
- Cancel eligible future appointments.
- Confirm completed inspections and record them in the local maintenance history.

### Profile & Contact

- View account email and manage a locally stored display name.
- Access service center contact information and opening hours.
- Open phone, email and Apple Maps for route planning.

## Business Logic

### Mileage-Based Maintenance

Maintenance is based on each vehicle's configured service interval and documented maintenance history. The app distinguishes between scheduled maintenance mileage and the actual mileage at which maintenance was performed. This allows scheduled milestones to remain independent of delays in completing maintenance.

The dashboard displays the next scheduled maintenance, remaining mileage and a visual maintenance status.

### Appointment Lifecycle

Bookings use three statuses: `pending`, `confirmed` and `completed`.

Firestore listeners update booking statuses, while booking and cancellation operations use Firestore transactions. Workshop-side confirmation and completion are handled manually through the Firebase Console in this prototype. Completed inspections can be recorded in the local maintenance history.

## Architecture

The project follows **MVVM (Model–View–ViewModel)**, with repositories and services encapsulating access to external data sources.

| Layer | Responsibility |
| --- | --- |
| Models | Vehicles, maintenance records, spare parts and appointments |
| Views | SwiftUI screens and reusable components |
| ViewModels | UI state and application logic |
| Repositories / Services | Firebase and external API communication |
| AVTTheme | Shared colors and UI styles |

## Technology Stack

| Technology | Purpose |
| --- | --- |
| Swift & SwiftUI | Application development and UI |
| SwiftData | Local persistence and model relationships |
| Firebase Authentication | Account registration and authentication |
| Cloud Firestore | Appointment slots, bookings and status updates |
| REST API, URLSession, async/await | Asynchronous spare parts requests |
| PhotosPicker & AsyncImage | Vehicle photos and product images |
| MapKit / Apple Maps | Location and route planning |
| SF Symbols | Interface icons |
| Xcode | Development environment |

## Data Management

- **Local:** SwiftData stores vehicles, maintenance history and spare parts favorites on the device.
- **Cloud:** Firebase Authentication manages user authentication. Cloud Firestore stores appointment availability and bookings.
- **External:** A REST API provides article number and OEM search results.

## Project Status

Completed as an individual iOS development final project and functional proof of concept. It is not a production-ready fleet management system.

Potential extensions include a dedicated workshop administration interface and centralized fleet data management.
