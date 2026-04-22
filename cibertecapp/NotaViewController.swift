//
//  NotaViewController.swift
//  cibertecapp
//
//  Created by XCODE on 4/04/26.
//

import UIKit
import CoreData

class NotaViewController: UIViewController, UITableViewDataSource {

    @IBOutlet weak var notasTableView: UITableView!
    
    var notas: [NotaEntity] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        notasTableView.dataSource = self
        listCoreData()
    }
    
    // indicar el numero de elementos que se mostraran
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return notas.count
    }
    
    // 1- prototipo que se usara
    // 2- los datos que se mostrara en cada celda
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "notaCell", for: indexPath) as! NotaTableViewCell
        let nota = notas[indexPath.row]
        cell.fechaLabel.text = nota.fecha
        cell.contenidoLabel.text = nota.contenido
        return cell
    }
    
    
    @IBAction func registrar(_ sender: Any) {
        openAlert()
    }

}


extension NotaViewController {
    
    func openAlert() {
        var textField = UITextField()
        let alert = UIAlertController(title: "Cibertec", message: "9 de cada 10 trabajan en su rubro", preferredStyle: .alert)
        alert.addTextField { (alertTextField) in
            alertTextField.placeholder = "Escribe tu nota"
            textField = alertTextField
        }
        let action = UIAlertAction(title: "Aceptar",
                                   style: .default) {_ in 
            let nota = textField.text!
            self.registerCoreData(contenido: nota)
        }
        alert.addAction(action)
        let actionCancel = UIAlertAction(title: "Cancelar", style: .cancel)
        alert.addAction(actionCancel)
        present(alert, animated: true)
    }
    
}

// CoreData
extension NotaViewController {
 
    func registerCoreData(contenido: String) {
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let context = appDelegate.persistentContainer.viewContext
        
        let entidad = NotaEntity(context: context)
        entidad.contenido = contenido
        entidad.fecha = getFechaActual()
        
        do {
            try context.save()
            self.listCoreData()
            
        } catch let error as NSError{
            print("Se presento un error")
        }
        
    }
    
    func listCoreData() {
        let delegate = UIApplication.shared.delegate as! AppDelegate
        let context = delegate.persistentContainer.viewContext
        do {
            let notasList = try context.fetch(NotaEntity.fetchRequest())
            notas = notasList
        } catch let error as NSError {
            print("Se presento un error")
        }
        notasTableView.reloadData()
    }
    
    func editCoreData() {}
    func deleteCoreData() {}
    
    func getFechaActual() -> String {
        let date = Date()
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy HH:mm:ss"
        let result = formatter.string(from: date)
        return result
    }
    
}
