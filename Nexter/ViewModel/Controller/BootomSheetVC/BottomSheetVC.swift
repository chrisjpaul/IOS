//
//  BottomSheetVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 15/01/23.
//

import UIKit

class BottomSheetVC: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    var getCompaignDetail:[UserCompaignDetail]?

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
           self.tableView.register(UINib(nibName: "BottomSheetCell", bundle: nil), forCellReuseIdentifier: "BottomSheetCell")

    }
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
       // self.dismiss(animated: true)
    }

}
extension BottomSheetVC:  UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
           return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return getCompaignDetail?.count ?? 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      
        let cell1 = tableView.dequeueReusableCell(withIdentifier: "BottomSheetCell", for: indexPath) as! BottomSheetCell
        let dict = getCompaignDetail?[indexPath.row]
        cell1.nameLbl.text = dict?.title
        cell1.detailLbl.text = dict?.description
        cell1.addressLbl.text = dict?.address
        
        return cell1
        
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let dict = getCompaignDetail?[indexPath.row]
        let cont = CommunityDirectionVC.init(nibName: "CommunityDirectionVC", bundle: nil)
        cont.getUserCampaign = dict
        cont.modalPresentationStyle = .fullScreen
        present(cont, animated: true, completion: nil)

//        self.navigationController?.pushViewController(cont, animated: true)
    }
}
