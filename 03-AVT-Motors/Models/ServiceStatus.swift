//
//  ServiceStatus.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 05.10.26.
//

enum ServiceStatus: String {
    case normal = "Normal"
    case approaching = "Bald fällig"
    case soon = "Demnächst fällig"
    case required = "Service erforderlich"
    case overdue = "Überfällig"
}
