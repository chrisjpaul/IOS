//
//  CommunityCell.swift
//  Nexter
//
//  Created by Shailendra Yadav on 14/01/23.
//

import UIKit

class CommunityCell: UITableViewCell {

    @IBOutlet weak var detailLbl: UILabel!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var communityImg: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        communityImg.clipsToBounds = true
        communityImg.layer.cornerRadius = 15
        communityImg.layer.maskedCorners = [.layerMaxXMinYCorner] // Top right corner, Top left corner respectively

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
