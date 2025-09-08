//
//  ContentView.swift
//  ThridPartiesLibrary
//
//  Created by Apple on 9/7/25.
//

import SwiftUI

struct ContentView: View {
    @State private var err: String = ""
    var body: some View {
        VStack {
           Text("NEw world")
            Button(action: {
                Task{
                    do{
                        try await AuthenticationView().logout()
                    }catch let e{
                        err = e.localizedDescription
                    }
                }
            }, label: {
                Text("Logout")
            })
            .buttonStyle(CustomButtonStyle())
        }
        .padding()
    }
}

#Preview {
    ContentView()
}



