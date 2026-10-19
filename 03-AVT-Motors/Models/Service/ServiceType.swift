//
//  ServiceType.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 19.10.26.
//


enum ServiceType: String, Codable, CaseIterable {
    case inspection
    case oilChange
    case diagnostics
    case repair
    case other
    
    var displayName: String {
        
        switch self {
        case .inspection:
            "Inspektion"
        case .oilChange:
            "Ölwechsel"
        case .diagnostics:
            "Fahrzeugdiagnose"
        case .repair:
            "Reparatur"
        case .other:
            "Sonstiges"
        }
        
    }
    
}
