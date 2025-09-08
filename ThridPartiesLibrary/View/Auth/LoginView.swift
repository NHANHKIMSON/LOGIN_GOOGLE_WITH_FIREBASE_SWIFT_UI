//
//  LoginView.swift
//  ThridPartiesLibrary
//
//  Created by Apple on 9/7/25.
//

import SwiftUI
import FirebaseAuth
import GoogleSignIn
import GoogleSignInSwift

struct LoginView: View {
    @State private var username: String = ""
    @State private var password: String = ""
    
    @State private var loginError: String = ""
    @State private var isLoginedIn: Bool = false
    @State private var vm = AuthenticationView()
    var body: some View {
        ZStack {
            Image("bg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea(.all)
            VStack(spacing: 16){
                HStack(alignment: .center){
                    Text("Login")
                        .bold()
                        .font(.largeTitle)
                }
                Form{
                    VStack(spacing: 16){
                        TextField("Enter Username", text: $username)
                            .padding()
                            .background(.thinMaterial)
                            .cornerRadius(.infinity)
                        SecureField("Enter Password", text: $password)
                            .padding()
                            .background(.thinMaterial)
                            .cornerRadius(.infinity)
                    }
                    
                }
                .formStyle(.columns)
                GoogleSignInButton(viewModel: GoogleSignInButtonViewModel(scheme: .dark)){
                    vm.signWithGoogle()
                }
                
                if !loginError.isEmpty{
                    Text("Login Error")
                }
                
                NavigationLink(value: isLoginedIn){
                    EmptyView()
                }
                .navigationDestination(isPresented: $isLoginedIn){
                    ContentView()
                        .navigationBarBackButtonHidden(true)
                }
                Button(action: {
                    login()
                }, label: {
                    Text("Login")
                        .frame(maxWidth: .infinity)
                })
                .buttonStyle(CustomButtonStyle())
            }
            .padding(32)
        }
    }
    func login(){
        Auth.auth().signIn(withEmail: username, password: password){ authResult, error in
            if let error = error {
                print(error.localizedDescription)
                loginError = error.localizedDescription
                return
            }else{
                isLoginedIn = true
            }
        }
    }
}

#Preview {
    LoginView()
}

struct CustomButtonStyle: ButtonStyle{
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .background(.blue)
            .foregroundStyle(.white)
            .clipShape(Capsule())
            .scaleEffect(configuration.isPressed ? 1.2 : 1)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
    }
}
