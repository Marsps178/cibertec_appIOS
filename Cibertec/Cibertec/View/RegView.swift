//
//  RegView.swift
//  Cibertec
//
//  Created by XCODE on 28/03/26.
//

import Foundation


import SwiftUI

struct RegView: View {
    @State private var usuario = ""
    @State private var password = ""
    @State private var names = ""
    @State private var dni = ""
    
    
    var body: some View {
        
        VStack(spacing: 25) {
            Spacer()
            VStack(alignment: .leading, spacing: 15) {
                VStack(alignment: .leading) {
                    Text("Welcome The Register")
                        .font(.headline)
                        .bold()
                }
            }.padding(.horizontal,40)

            
            // Agregamos un Vstack o un conetndor para poder asginar tamaños
            VStack(alignment: .leading, spacing: 15) {
                VStack(alignment: .leading) {
                    Text("Name's and surname's ")
                        .font(.headline)
                    TextField("Typing your name", text: $names)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .autocapitalization(.none)
                }
                
                VStack(alignment: .leading) {
                    Text("Dni")
                        .font(.headline)
                    SecureField("Typing your dni", text: $dni)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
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
                    print("Registrar)")
                }) {
                    Text("Registrar")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
            }
            .padding(.horizontal, 40)
            .navigationTitle("Registro")
            
            Spacer()
        }
    }
}


// Vista previa
struct RegView_Previews: PreviewProvider {
    static var previews: some View {
        RegView()
    }
}
