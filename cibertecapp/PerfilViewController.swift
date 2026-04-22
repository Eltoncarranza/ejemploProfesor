//
//  PerfilViewController.swift
//  cibertecapp
//
//  Created by XCODE on 21/04/26.
//

import UIKit

class PerfilViewController: UIViewController {

    @IBOutlet weak var nombresLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let userDefaults = UserDefaults.standard
        if let nombres = userDefaults.string(forKey: "nombres") {
            nombresLabel.text = nombres
        }
    }
    

}
