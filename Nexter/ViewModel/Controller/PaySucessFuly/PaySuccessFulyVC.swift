//
//  PaySuccessFulyVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 15/01/23.
//

import UIKit

class PaySuccessFulyVC: UIViewController {

    @IBOutlet weak var amountLbl: UILabel!
    var amountStr:String?

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        amountLbl.text = amountStr
    }
    @IBAction func closeAction(_ sender: Any) {
        let storyBaord = UIStoryboard(name: "Main", bundle: nil)
        let cont = storyBaord.instantiateViewController(withIdentifier: "TabBarContollerVC") as! TabBarContollerVC
        cont.selectedIndex = 3
        let nav = UINavigationController(rootViewController: cont)
        UIApplication.shared.windows.first?.rootViewController = nav
    }
}
