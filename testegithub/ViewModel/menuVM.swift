//
//  userVM.swift
//  testegithub
//
//  Created by iredefbmac_26 on 31/10/25.
//

import Foundation
import Combine

final class menuVM: ObservableObject {
    @Published var items: [menuItems] = []
    
    func addItem(namePlate: String, description: String, price: Double) {
            let item = menuItems(namePlate: namePlate, description: description, price: price)
            items.append(item)
        }

        func canAdd(title: String, description: String, price: Double) -> Bool {
            return !title.trimmingCharacters(in: .whitespaces).isEmpty && price >= 0
        }
}

