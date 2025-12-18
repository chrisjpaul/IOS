//
//  LoadingCell.swift
//  Nexter
//
//  Created by Shailendra Yadav on 20/02/23.
//

import UIKit

class LoadingCell: UITableViewCell {

    @IBOutlet weak var startActivity: UIActivityIndicatorView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
