//
//  BibliotecaViewController.swift
//  cibertecapp
//
//  Created by XCODE on 7/04/26.
//

import UIKit

class BibliotecaViewController: UIViewController, UITableViewDataSource {
    
    @IBOutlet weak var bibliotecaTableView: UITableView!
    
    var libros: [Libro] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bibliotecaTableView.dataSource = self
        libros.append(Libro(portada: "harry1", titulo: "Harry Potter y La Piedra Filosofal", autor: "JK Rowling", descripcion: "Narra la vida de un joven mago que vive con sus malvados tios, pero su vida cambia cuando es invitado a estudiar en la escuela de magos"))
        libros.append(Libro(portada: "harry2", titulo: "Harry Potter y La Piedra Filosofal", autor: "JK Rowling", descripcion: "Narra la vida de un joven mago que vive con sus malvados tios, pero su vida cambia cuando es invitado a estudiar en la escuela de magos"))
        libros.append(Libro(portada: "harry3", titulo: "Harry Potter y La Piedra Filosofal", autor: "JK Rowling", descripcion: "Narra la vida de un joven mago que vive con sus malvados tios, pero su vida cambia cuando es invitado a estudiar en la escuela de magos"))
        libros.append(Libro(portada: "harry4", titulo: "Harry Potter y La Piedra Filosofal", autor: "JK Rowling", descripcion: "Narra la vida de un joven mago que vive con sus malvados tios, pero su vida cambia cuando es invitado a estudiar en la escuela de magos"))
        libros.append(Libro(portada: "harry5", titulo: "Harry Potter y La Piedra Filosofal", autor: "JK Rowling", descripcion: "Narra la vida de un joven mago que vive con sus malvados tios, pero su vida cambia cuando es invitado a estudiar en la escuela de magos"))
        libros.append(Libro(portada: "harry6", titulo: "Harry Potter y La Piedra Filosofal", autor: "JK Rowling", descripcion: "Narra la vida de un joven mago que vive con sus malvados tios, pero su vida cambia cuando es invitado a estudiar en la escuela de magos"))
        libros.append(Libro(portada: "harry7", titulo: "Harry Potter y La Piedra Filosofal", autor: "JK Rowling", descripcion: "Narra la vida de un joven mago que vive con sus malvados tios, pero su vida cambia cuando es invitado a estudiar en la escuela de magos"))
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return libros.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "bibliotecaCell", for: indexPath) as! BibliotecaTableViewCell
        
        let libro = libros[indexPath.row]
        cell.portadaImageView.image = UIImage(named: libro.portada)
        cell.tituloLabel.text = libro.titulo
        cell.autorLabel.text = libro.autor
        cell.descripcionLabel.text = libro.descripcion
        
        return cell
    }

}
