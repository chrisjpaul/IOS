//
//  PostsDetailVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 14/01/23.
//

import UIKit
import FittedSheets

class PostsDetailVC: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var postLbl: UILabel!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descriptionLbl: UILabel!
    @IBOutlet weak var postImg: UIImageView!
    @IBOutlet weak var commentTxt: UITextField!
    @IBOutlet weak var commentLbl: UILabel!
    @IBOutlet weak var tblHeight: NSLayoutConstraint!
    
    @IBOutlet weak var lblReplyingTo: UILabel!
    @IBOutlet weak var replyingToView: UIView!{
        didSet{
            replyingToView.isHidden = true
        }
    }
    var getBlog:PostData?
    var getpostID:Int?
    var postcomment:[postCommentData] = []
    
    var parentCommentId = ""
    var replyIndex = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.tableView.register(UINib(nibName: "PostCell", bundle: nil), forCellReuseIdentifier: "PostCell")
        tableView.register(UINib(nibName: "CommentsHeaderView", bundle: nil), forHeaderFooterViewReuseIdentifier: "CommentsHeaderView")
        
        postImg.clipsToBounds = true
        postImg.layer.cornerRadius = 15
        postImg.layer.maskedCorners = [.layerMaxXMinYCorner] // Top right corner, Top left corner respectively
        let getPostImg = getBlog?.postImages
        if getPostImg?.count ?? 0 > 0 {
            let postObj = getPostImg?[0]
            self.postImg.sd_setImage(with: URL(string: API.BASE_URL_image + ( postObj?.itemName ?? "")), placeholderImage: UIImage(named: "image.png"))

        }
         self.titleLbl.text =  self.getBlog?.title
        self.descriptionLbl.text =  self.getBlog?.description
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
//        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
//            let decoder = JSONDecoder()
//            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
//                getCommentPost(para: [:], token: userData.data?.token, postID: getpostID ?? 0)
//            }
//        }
    }

    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnComments(_ sender: Any) {
        
        let nextVC = CommentVC.init(nibName: "CommentVC", bundle: nil)
//        let nextVC: CommentVC = UIStoryboard(storyboard: .Main, bundle: nil).controller()
        nextVC.getpostID = self.getpostID
                
        let window = UIApplication.shared.keyWindow
        let bottomPadding = window?.safeAreaInsets.bottom
        
        
        let nav = UINavigationController(rootViewController: nextVC)
        nav.setNavigationBarHidden(true, animated: false)
        let sheetController = SheetViewController(controller: nav, sizes: [.percent(0.80)])
        sheetController.contentBackgroundColor = .clear
  
        sheetController.cornerRadius = 15
        sheetController.gripSize = CGSize(width: 60, height: 3)
        sheetController.gripColor = UIColor.white
        sheetController.dismissOnOverlayTap = true
        sheetController.dismissOnPull = true
        sheetController.overlayColor = UIColor.init(red: 1/255.0, green: 23/255.0, blue: 59/255.0, alpha: 0.8)
        
        self.present(sheetController, animated: true, completion: nil)
        
        
        
    }
    
    
    @IBAction func btnDismissReply(_ sender: Any) {
        self.parentCommentId = ""
        self.replyingToView.isHidden = true
    }
    
    @IBAction func commentAction(_ sender: Any) {
        if commentTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter comment" ,controller:self)
        }
        else{
            if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                let decoder = JSONDecoder()
                if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                    let para:[String:Any] = ["post_id":getBlog?.id ?? 0,
                                             "name":userData.data?.user?.name ?? "",
                                             "comment":self.commentTxt.text ?? "",
                                             "commentable_id":parentCommentId,
                                             "status": 1]
                    addComment(para: para,
                               token: userData.data?.token,
                               postId: "\(getBlog?.id ?? 0)",
                               name:userData.data?.user?.name ?? "",
                               commentableId: parentCommentId,
                               comment: self.commentTxt.text ?? "")
                    print("para::",para)
                }
            }
          
        }
    }
    func addComment(para:[String:Any], token:String?, postId:String, name:String, commentableId:String?,comment:String?) {
        APIManager.shared.AddpostComment(parameters: para, post_id: postId, name: name, comment: comment ?? "", commentable_id: commentableId, ApiUrl: "https://nexterapp.nexterforall.com/api/post_comment", token: token) { response in
            /*let getResponse = response  as? AddCampaign
            if getResponse?.status == "success"
            {
                DispatchQueue.main.async {
                    self.commentTxt.text = ""
                    self.parentCommentId = ""
                    self.replyingToView.isHidden = true
                    if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                        let decoder = JSONDecoder()
                        if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                            self.getCommentPost(para: [:], token: userData.data?.token, postID: self.getpostID ?? 0)
                        }
                    }
                }
            }*/
            let getResponse = response as? Comment
            if getResponse?.status == "success"
            {
                DispatchQueue.main.async {
                    self.commentTxt.text = ""
                    self.parentCommentId = ""
                    self.replyingToView.isHidden = true
                    let dataComment = getResponse?.data ?? []
                    if dataComment.count > 0
                    {
                        self.postcomment.insert(dataComment.first!, at: 0)
//                        self.postcomment.append(dataComment.first!)

                        

                        self.tableView.contentSize.height = self.tblHeight.constant *  CGFloat(self.postcomment.count)
                        self.tableView.reloadData()
                        
                        self.tableView.scrollToRow(at: IndexPath(item:NSNotFound, section: 0), at: .top, animated: true)
                        self.tableView.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
                    }
                }
            }
            else
            {
                self.showErrorAlertWithMsg(msg: getResponse?.message ?? "", controller: self)
            }
        }
    }
   func getCommentPost(para:[String:Any],token:String?, postID:Int?)
    {
        self.postcomment  = []
        APIManager.shared.getCommentMethod(parameters: para, ApiUrl: API.BASE_URL + API.post_comment_list + "\(postID ?? 0)" , token: token) { response in
            let getResponse = response as? Comment
            if getResponse?.status == "success"
            {
                DispatchQueue.main.async {
                    self.postcomment = (getResponse?.data ?? [])//.reversed()
                    self.tableView.contentSize.height = self.tblHeight.constant *  CGFloat(self.postcomment.count)
                    self.tableView.reloadData()
                    
                }
            }
            else
            {
                self.showErrorAlertWithMsg(msg: getResponse?.message ?? "", controller: self)
            }
        }
    }
    @objc func replyAction(sender: UIButton){

        let obj = self.postcomment[sender.tag]
 
        self.replyIndex = sender.tag
        print("Reply index : ",self.replyIndex)
        if let username = obj.name {
            self.lblReplyingTo.text = "replying to \(username)"
        }
        
        self.replyingToView.isHidden = false
        self.parentCommentId = "\(obj.id ?? 0)"
        print("parentCommentId ::",parentCommentId)
        self.commentTxt.becomeFirstResponder()
        
    }
}
extension PostsDetailVC:  UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
           return self.postcomment.count
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.postcomment[section].replies?.count ?? 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      
        let cell1 = tableView.dequeueReusableCell(withIdentifier: "PostCell", for: indexPath) as! PostCell
        cell1.selectionStyle = .none
        let obj = self.postcomment[indexPath.section].replies?[indexPath.row]
        cell1.titlelb.text = obj?.comment
        cell1.postedByLbl.text = obj?.name
        cell1.hoursLbl.text = obj?.date
//        cell1.replyBtn.tag = indexPath.row
//        cell1.replyBtn.addTarget(self, action: #selector(replyAction(sender:)), for: .touchUpInside)

        return cell1
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
     
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        let headerView = tableView.dequeueReusableHeaderFooterView(withIdentifier: "CommentsHeaderView") as! CommentsHeaderView
        let obj = self.postcomment[section]
        headerView.titlelb.text = obj.comment
        headerView.postedByLbl.text = obj.name
        headerView.hoursLbl.text = obj.date
        headerView.replyBtn.tag = section
        headerView.replyBtn.addTarget(self, action: #selector(replyAction(sender:)), for: .touchUpInside)
        return headerView
        
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return UITableView.automaticDimension
    }

}

