//
//  ServiceSlot.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 19.10.26.
//
import Foundation
import FirebaseFirestore

struct ServiceSlot: Identifiable, Codable {
    
    @DocumentID var id: String?
    var startTime: Date
    var endTime: Date
    var isAvailable: Bool
    var createdAt: Date
    
    static let durationMins: Int = 90
    
}
