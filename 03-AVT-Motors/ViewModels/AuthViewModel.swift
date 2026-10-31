//
//  AuthViewModel.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 25.10.26.
//


import Foundation
import Observation
import FirebaseAuth

@MainActor
@Observable
class AuthViewModel {

    var email: String = ""
    var password: String = ""
    var isAuthenticated: Bool = false
    var accountEmail: String = ""
    var errorMessage: String? = nil

    private var authListener: NSObjectProtocol?

    init() {
        authListener = FirebaseManager.shared.auth
            .addStateDidChangeListener { [weak self] _, user in

                let isLoggedIn = user != nil

                Task { @MainActor [weak self] in
                    self?.isAuthenticated = isLoggedIn
                    self?.accountEmail = user?.email ?? ""
                }
            }
    }

    func signIn() async {
        errorMessage = nil

        do {
            try await FirebaseManager.shared.auth.signIn(
                withEmail: email,
                password: password
            )
            isAuthenticated = true
        } catch {
            errorMessage = error.localizedDescription
            print("Fehler beim Anmelden: \(error.localizedDescription)")
        }
    }

    func signUp() async {
        errorMessage = nil

        do {
            try await FirebaseManager.shared.auth.createUser(
                withEmail: email,
                password: password
            )
            isAuthenticated = true
        } catch {
            errorMessage = error.localizedDescription
            print("Fehler bei der Registrierung: \(error.localizedDescription)")
        }
    }

    func signOut() {
        errorMessage = nil

        do {
            try FirebaseManager.shared.auth.signOut()
            isAuthenticated = false
            email = ""
            password = ""
            accountEmail = ""
        } catch {
            errorMessage = error.localizedDescription
            print("Fehler beim Abmelden: \(error.localizedDescription)")
        }
    }
    
    isolated deinit {
        if let listener = authListener {
            FirebaseManager.shared.auth.removeStateDidChangeListener(listener)
        }
    }
    
}

