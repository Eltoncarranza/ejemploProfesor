//
//  Persona.swift
//  cibertecapp
//
//  Created by XCODE on 4/04/26.
//

import Foundation

class Persona {
    var nombre: String
    var edad: Int
    var dni: Int
    init(nombre: String, edad: Int, dni: Int) {
        self.nombre = nombre
        self.edad = edad
        self.dni = dni
    }
}


struct PersonaStruct {
    var nombre: String
    var edad: Int
    var dni: Int
}

