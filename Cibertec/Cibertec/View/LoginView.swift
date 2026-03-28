//
//  LoginView.swift
//  Cibertec
//
//  Created by XCODE on 28/03/26.
//

import Foundation

import SwiftUI

struct LoginView: View {

    
    var body: some View {
        // Todo debe estar dentro de este VStack principal
        
        NavigationStack{
        VStack(spacing: 25) {
            Spacer()
            Image("logo_cibertec")
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 150)
            
            // Agregamos un Vstack o un conetndor para poder asginar tamaños
            VStack(spacing: 10) {
                NavigationLink(destination: RegisterView() ){
                    Text("Entrar")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
                NavigationLink(destination:RegView()){
                    Text("Registrar")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .foregroundColor(.blue)
                        .cornerRadius(10)
                }
            }
            .padding(.horizontal, 40)
            
            Spacer()
        }
      }
    }
}


// Vista previa
struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
