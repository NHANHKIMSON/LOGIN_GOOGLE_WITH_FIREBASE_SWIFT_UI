//
//  InitailView.swift
//  ThridPartiesLibrary
//
//  Created by Apple on 9/7/25.
//

import SwiftUI
import Firebase
import FirebaseAuth
struct InitailView: View {
    @State private var userLogedIn = (Auth.auth().currentUser != nil)
    var body: some View {
        VStack{
            if userLogedIn {
                ContentView()
            }else{
                LoginView()
            }
        }
        .onAppear{
            Auth.auth().addStateDidChangeListener{ auth, user in
                if user != nil {
                    userLogedIn = true
                }else {
                    userLogedIn = false
                }
            }
        }
    }
}
#Preview {
    InitailView()
}
