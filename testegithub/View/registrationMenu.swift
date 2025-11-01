//
//  registrationMenu.swift
//  testegithub
//
//  Created by iredefbmac_26 on 31/10/25.
//

import SwiftUI

struct registrationMenu: View {
    @StateObject private var vm = menuVM()

        @State private var namePlate = ""
        @State private var description  = ""
        @State private var price: Double = 0.0
        @State private var showSaved = false

        var body: some View {
            NavigationView {
                Form {
                    Section("Nome do Prato") {
                        TextField("Ex: Spaguetti", text: $namePlate)
                    }

                    Section("Descrição") {
                        TextEditor(text: $description)
                            .frame(minHeight: 80)
                    }

                    Section("Preço") {
                        TextField(
                            "Preço",
                            value: $price,
                            format: .currency(code: Locale.current.currencyCode ?? "BRL")
                        )
                        .keyboardType(.decimalPad)
                    }

                    Section {
                        Button("Salvar") {
                            // passe o Double diretamente — não converta para String
                            guard vm.canAdd(title: namePlate, description: description, price: price) else { return }
                            vm.addItem(namePlate: namePlate, description: description, price: price)
                            namePlate = ""
                            description = ""
                            price = 0.0
                            showSaved = true
                        }
                        .disabled(!vm.canAdd(title: namePlate, description: description, price: price))
                        .alert("Salvo", isPresented: $showSaved) { Button("OK", role: .cancel) {} }
                    }

                }
                .navigationTitle("Cadastro de Prato")
            }
    }
}

#Preview {
    registrationMenu()
}
