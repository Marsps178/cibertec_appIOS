//
//  MainView.swift
//  Cibertec
//
//  Created by XCODE on 28/03/26.
//

import Foundation

import SwiftUI

struct MainView: View {
    // 1. Necesitas declarar estas variables para que los campos funcionen
    @State private var email = ""
    @State private var password = ""
    
    var body: some View {
        VStack(spacing: 20) {
            
            // Título superior
            VStack(alignment: .leading, spacing: 15) {
                Text("Library")
                    .font(.headline)
                    .bold()
            }
            .padding(.horizontal, 40)
            .padding(.top, 20)
            

            HStack(alignment: .center, spacing: 15) {
                Image("portad")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                
                VStack(alignment: .leading, spacing: 15) {
                    VStack(alignment: .leading) {
                        Text("Harry Potter and brock Filosofal")
                            .font(.subheadline)
                            .bold()

                    }
                    
                    VStack(alignment: .leading) {
                        Text("1997")
                            .font(.subheadline)
                            .bold()
                    }
                    
                    VStack(alignment: .leading) {
                        Text("Harry Potter es una saga de fantasía sobre un niño huérfano que, al cumplir 11 años, descubre que es mago y es invitado a estudiar en el Colegio Hogwarts de Magia y Hechicería. Junto a sus amigos Ron y Hermione, Harry enfrenta peligros, aprende magia y lucha contra el oscuro Lord Voldemort, quien mató a sus padres.")
                            .font(.subheadline)
                            .bold()
                            .lineLimit(3)

                    }
                    
                }
            }
            .padding(.horizontal, 20)
            
            Spacer()
        }
    }
}

struct MainView_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
    }
}
