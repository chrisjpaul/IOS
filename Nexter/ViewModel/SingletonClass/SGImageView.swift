

import UIKit

@IBDesignable
class SGImageView: UIImageView {

    // corner layer circular
    @IBInspectable
    public var corner_Radius: CGFloat = 2.0 {
        didSet {
              self.layer.cornerRadius = self.corner_Radius
        }
    }
     
    // corner layer border color
     @IBInspectable
     public var border_Color: UIColor = UIColor.black {
         didSet {
             self.layer.borderColor = self.border_Color.cgColor
         }
     }
     
    // corner layer border width
     @IBInspectable
     public var border_Width: CGFloat = 2.0 {
         didSet {
               self.layer.borderWidth = self.border_Width
         }
     }
    
//    @IBInspectable var dashWidth: CGFloat = 0
//    @IBInspectable var dashColor: UIColor = .clear
//    @IBInspectable var dashLength: CGFloat = 0
//    @IBInspectable var betweenDashesSpace: CGFloat = 0
//
//    var dashBorder: CAShapeLayer?
//
//    override func layoutSubviews() {
//        super.layoutSubviews()
//        dashBorder?.removeFromSuperlayer()
//        let dashBorder = CAShapeLayer()
//        dashBorder.lineWidth = dashWidth
//        dashBorder.strokeColor = dashColor.cgColor
//        dashBorder.lineDashPattern = [dashLength, betweenDashesSpace] as [NSNumber]
//        dashBorder.frame = bounds
//        dashBorder.fillColor = nil
//        if cornerRadius > 0 {
//            dashBorder.path = UIBezierPath(roundedRect: bounds, cornerRadius: cornerRadius).cgPath
//        } else {
//            dashBorder.path = UIBezierPath(rect: bounds).cgPath
//        }
//        layer.addSublayer(dashBorder)
//        self.dashBorder = dashBorder
//    }

}
