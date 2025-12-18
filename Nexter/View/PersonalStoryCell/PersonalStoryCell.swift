//
//  PersonalStoryCell.swift
//  Nexter
//
//  Created by Shailendra Yadav on 15/01/23.
//

import UIKit

class PersonalStoryCell: UITableViewCell {

    @IBOutlet weak var desLbl: UILabel!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var img: SGImageView!
    @IBOutlet weak var lblTime: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
