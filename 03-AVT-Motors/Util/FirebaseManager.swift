//
//  FirebaseManager.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 24.10.26.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class FirebaseManager {
    let auth = Auth.auth()
    let database = Firestore.firestore()
    
    static let shared = FirebaseManager()
    
    private init() {}
    
    var userId: String? {
        auth.currentUser?.uid
    }
}
