//
//  AVTContact.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 01.11.26.
//

import Foundation

enum AVTContact {

    static let companyName = "AVT Motors Berlin"
    static let description = "Service & Kundenbetreuung"

    static let phone = "+49 30 23125 123"
    static let phoneNumber = "+493023125123"

    static let email = "service@avt-motors.example"

    static let street = "Columbiadamm 10"
    static let postalCode = "12101"
    static let city = "Berlin"

    static var fullAddress: String {
        "\(street), \(postalCode) \(city), Deutschland"
    }
    
    static let weekdayHours = "08:00 – 18:00"
    static let saturdayHours = "Geschlossen"
    static let sundayHours = "Geschlossen"
    
}
