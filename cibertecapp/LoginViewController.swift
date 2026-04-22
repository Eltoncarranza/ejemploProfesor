//
//  LoginViewController.swift
//  cibertecapp
//
//  Created by XCODE on 14/04/26.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class LoginViewController: UIViewController {

    @IBOutlet weak var correoTextField: UITextField!
    @IBOutlet weak var claveTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func verificarCredenciales(_ sender: Any) {
        let correo = correoTextField.text ?? ""
        let clave = claveTextField.text ?? ""
        
        Auth.auth().signIn(withEmail: correo,
                           password: clave) { result, error in
            if let result = result {
                let uid = result.user.uid
                self.getDataFirestore(uid: uid)
            } else {
                print("Login incorrecto")
            }
        }
    }
    
    func getDataFirestore(uid: String) {
        let db = Firestore.firestore()
        let docRef = db.collection("usuarios").document(uid)
        docRef.getDocument { (document, error) in
            if let document = document, document.exists {
                let data = document.data()
                let nombres = data?["nombresApellidos"] as! String
                let correo = data?["correo"] as! String
                let dni = data?["dni"] as! String
                self.saveDataSession(nombres: nombres, correo: correo, dni: dni)
                self.goToHome()
            } else {
                let dataDescription = "nil" as Any
                print("Document does not exist: \(dataDescription)")
            }
        }
    }
    
    func saveDataSession(nombres: String, correo: String, dni: String) {
        let userDefaults = UserDefaults.standard
        userDefaults.set(nombres, forKey: "nombres")
        userDefaults.set(correo, forKey: "correo")
        userDefaults.set(dni, forKey: "dni")
        userDefaults.set(true, forKey: "isLogin")
    }
    
    func goToHome() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "menuView")
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true, completion: nil)
    }
    
}
