//
//  AllCampaignCell.swift
//  Nexter
//
//  Created by Shailendra Yadav on 14/01/23.
//

import UIKit

class AllCampaignCell: UITableViewCell {
    @IBOutlet weak var foodLbl: UILabel!
    @IBOutlet weak var goalLbl: UILabel!
    @IBOutlet weak var covidLbl: UILabel!
    @IBOutlet weak var progressView: UIProgressView!
    @IBOutlet weak var byLbl: UILabel!
    @IBOutlet weak var deleteBtn: SGButton!
    @IBOutlet weak var proImg: UIImageView!
    
    @IBOutlet weak var viewBtnHeight: NSLayoutConstraint!
    @IBOutlet weak var viewBtn: UIView!
    @IBOutlet weak var editBtn: SGButton!
    
    @IBOutlet weak var btnReportCampaign: UIButton!
    
    @IBOutlet weak var lblCampaignNotPublish: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
