//
//  RegisterView.swift
//  Cibertec
//
//  Created by XCODE on 28/03/26.
//

import Foundation


import SwiftUI

struct RegisterView: View {
    // add to variables for usuario typing
    @State private var usuario = ""
    @State private var password = ""
    
    var body: some View {
        
        // Add to many principal Container VStack
        VStack(spacing: 25) {
            Spacer()
            Image("logo_cibertec")
                .resizable()
                .scaledToFit()
                .frame(width: 150,height: 150)
            
            VStack(alignment: .leading, spacing: 15) {
                VStack(alignment: .leading) {
                    Text("Welcome the login")
                        .font(.headline)
                        .bold()
                }
            }.padding(.horizontal,40)

            
            // Agregamos un Vstack o un conetndor para poder asginar tamaños
            VStack(alignment: .leading, spacing: 15) {
                VStack(alignment: .leading) {
                    Text("Email")
                        .font(.headline)
                    TextField("Typing your email", text: $usuario)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .autocapitalization(.none)
                }
                
                VStack(alignment: .leading) {
                    Text("Password")
                        .font(.headline)
                    SecureField("Typing your password", text: $password)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
            }
            .padding(.horizontal, 40)
            
            
            VStack(spacing: 10) {
                Button(action: {
                    print("Login con: \(usuario)")
                }) {
                    Text("Entrar")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
            }
            .padding(.horizontal, 40)
            
            Spacer()
        }
    }
}


// Vista previa
struct RegisterView_Previews: PreviewProvider {
    static var previews: some View {
        RegisterView()
    }
}
