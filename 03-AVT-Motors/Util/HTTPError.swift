//
//  HTTPError.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation

enum HTTPError: Error {
    case invalidURL
    case fetchFailed
    case invalidResponse
    case decodingFailed
    case httpStatusCode(Int)

    var message: String {
        switch self {
        case .invalidURL:
            "Die URL ist ungültig."

        case .fetchFailed:
            "Die Ersatzteile konnten nicht geladen werden."

        case .invalidResponse:
            "Die Serverantwort ist ungültig."

        case .decodingFailed:
            "Die Daten konnten nicht verarbeitet werden."

        case .httpStatusCode(let statusCode):
            switch statusCode {
            case 401, 403:
                "Die Anfrage wurde nicht autorisiert. Bitte überprüfe den API-Zugang."

            case 404:
                "Der angeforderte Endpunkt wurde nicht gefunden."

            case 500...599:
                "Der Server ist momentan nicht verfügbar. Bitte versuche es später erneut."

            default:
                "Beim Laden der Ersatzteile ist ein Fehler aufgetreten (HTTP \(statusCode))."
            }
        }
    }
}
