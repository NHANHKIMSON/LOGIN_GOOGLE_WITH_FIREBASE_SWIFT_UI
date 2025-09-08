//
//  Authentication.swift
//  ThridPartiesLibrary
//
//  Created by Apple on 9/7/25.
//
import SwiftUI
import FirebaseAuth
import Firebase
import GoogleSignIn
class AuthenticationView: ObservableObject {
    @Published var loginSuccessed: Bool = false
    // Sign With Google
    func signWithGoogle(){
        guard let clientId = FirebaseApp.app()?.options.clientID else { return }
        let config = GIDConfiguration(clientID: clientId)
        GIDSignIn.sharedInstance.configuration = config
        
        GIDSignIn.sharedInstance.signIn(withPresenting: Application_utility.rootViewController){ signResult, error in
            
            // handle error
            if let error = error{
                print(error.localizedDescription)
                return
            }
            
            // get user token
            
            guard let user = signResult?.user, let idToken = user.idToken else{
                print("Fail to upwrapp user or token!")
                return
            }
            
            // get user credentail
            
            let credentail = GoogleAuthProvider.credential(
                withIDToken: idToken.tokenString,
                accessToken: user.accessToken.tokenString)
            
            Auth.auth().signIn(with: credentail){ res, error in
                if let error = error {
                    print("Firebase signin fail! \(String(describing: error.localizedDescription))")
                    return
                }
                
                guard let user = res?.user else { return }
                print("User are logined: \(user)")
            }
            
        }
        
    }
    // Louot Func
    func logout() async throws{
        GIDSignIn.sharedInstance.signOut()
        try Auth.auth().signOut()
    }
}
