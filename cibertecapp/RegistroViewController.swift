//
//  RegistroViewController.swift
//  cibertecapp
//
//  Created by XCODE on 14/04/26.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class RegistroViewController: UIViewController {

    @IBOutlet weak var nombresTextField: UITextField!
    @IBOutlet weak var correoTextField: UITextField!
    @IBOutlet weak var dniTextField: UITextField!
    @IBOutlet weak var claveTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func registrar(_ sender: Any) {
        let nombres = nombresTextField.text ?? ""
        let correo = correoTextField.text ?? ""
        let dni = dniTextField.text ?? ""
        let clave = claveTextField.text ?? ""
        registerAuth(correo: correo, clave: clave,
                     nombres: nombres, dni: dni)
    }
    
    private func registerAuth(correo: String, clave: String, nombres: String, dni: String) {
        Auth.auth().createUser(withEmail: correo,
                               password: clave) { (result, error) in
            if let error = error {
                print("Error al crear usuario")
            } else if let result = result {
                print("Usuario creado exitosamente")
                let uid = result.user.uid
                self.registerFirestore(uid: uid, nombres: nombres, correo: correo, dni: dni)
            }
        }
    }
    
    private func registerFirestore(uid: String, nombres: String, correo:String, dni: String) {
        let db = Firestore.firestore()
        let data: [String: Any] = ["nombresApellidos": nombres, "correo": correo, "dni": dni]
        db.collection("usuarios").document(uid).setData(data) { (error) in
            if let error = error {
                print("Error al guardar en firestore")
            } else {
                print("Datos guardados exitosamente")
                self.dismiss(animated: true)
            }
        }
    }
    

}
