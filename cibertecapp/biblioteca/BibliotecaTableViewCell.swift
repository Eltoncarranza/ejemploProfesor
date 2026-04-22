//
//  BibliotecaTableViewCell.swift
//  cibertecapp
//
//  Created by XCODE on 7/04/26.
//

import UIKit

class BibliotecaTableViewCell: UITableViewCell {

    @IBOutlet weak var portadaImageView: UIImageView!
    @IBOutlet weak var tituloLabel: UILabel!
    @IBOutlet weak var autorLabel: UILabel!
    @IBOutlet weak var descripcionLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
