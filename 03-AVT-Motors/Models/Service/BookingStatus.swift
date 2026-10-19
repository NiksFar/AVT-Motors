//
//  BookingStatus.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 19.10.26.
//

enum BookingStatus: String, Codable {
    case pending
    case confirmed
    case completed
    
    var displayName: String {
        switch self {
        case .pending:
            "Ausstehend"
        case .confirmed:
            "Bestätigt"
        case .completed:
            "Abgeschlossen"
        }
    }
    
}
