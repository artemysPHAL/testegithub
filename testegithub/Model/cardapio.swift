//
//  menu.swift
//  testegithub
//
//  Created by iredefbmac_26 on 31/10/25.
//

import Foundation
import SwiftUICore

struct menuItems: Identifiable, Hashable {
    var id: UUID = UUID()
    var namePlate: String
    var description: String
    //var imageDishe: String
    var price: Double
    
    init(namePlate: String, description: String, price: Double) {
        self.id = UUID()
        self.namePlate = namePlate
        self.description = description
        self.price = price
       
    }
}

