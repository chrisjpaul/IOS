

import UIKit
import QuartzCore

@IBDesignable
class SGView: UIView {

 @IBInspectable
   public var cornerRadius: CGFloat = 2.0 {
       didSet {
             self.layer.cornerRadius = self.cornerRadius
       }
   }
    @IBInspectable
    public var border_Color: UIColor = UIColor.black {
        didSet {
            self.layer.borderColor = self.border_Color.cgColor
        }
    }
    
    @IBInspectable
    public var border_Width: CGFloat = 2.0 {
        didSet {
              self.layer.borderWidth = self.border_Width
        }
    }

    
    @IBInspectable
    public var showShadow: Bool = false {
        didSet {
            if showShadow
            {
                self.dropShadow()
            }
        }
    }
    @IBInspectable var shadow_Color: UIColor = UIColor.clear {
        didSet {
            self.layer.shadowColor = shadow_Color.cgColor
        }
    }
    @IBInspectable var firstColor: UIColor = UIColor.clear {
           didSet {
               updateView()
           }
       }
       
       @IBInspectable var secondColor: UIColor = UIColor.clear {
           didSet {
               updateView()
           }
       }

       @IBInspectable var isHorizontal: Bool = true {
           didSet {
               updateView()
           }
       }
    
    override class var layerClass: AnyClass {
        get {
            return CAGradientLayer.self
        }
    }
    
    func updateView() {
        let layer = self.layer as! CAGradientLayer
        layer.colors = [firstColor, secondColor].map {$0.cgColor}
        if (isHorizontal) {
            layer.startPoint = CGPoint(x: 0, y: 0.5)
            layer.endPoint = CGPoint (x: 1, y: 0.5)
        } else {
            layer.startPoint = CGPoint(x: 0.5, y: 0)
            layer.endPoint = CGPoint (x: 0.5, y: 1)
        }
    }
    
    @IBInspectable var dashWidth: CGFloat = 0
    @IBInspectable var dashColor: UIColor = .clear
    @IBInspectable var dashLength: CGFloat = 0
    @IBInspectable var betweenDashesSpace: CGFloat = 0
    
    var dashBorder: CAShapeLayer?
    
    override func layoutSubviews() {
        super.layoutSubviews()
        dashBorder?.removeFromSuperlayer()
        let dashBorder = CAShapeLayer()
        dashBorder.lineWidth = dashWidth
        dashBorder.strokeColor = dashColor.cgColor
        dashBorder.lineDashPattern = [dashLength, betweenDashesSpace] as [NSNumber]
        dashBorder.frame = bounds
        dashBorder.fillColor = nil
        if cornerRadius > 0 {
            dashBorder.path = UIBezierPath(roundedRect: bounds, cornerRadius: cornerRadius).cgPath
        } else {
            dashBorder.path = UIBezierPath(rect: bounds).cgPath
        }
        layer.addSublayer(dashBorder)
        self.dashBorder = dashBorder
    }
    
}

extension UIView
{
    func setBorderLine()
    {
        var viewBorder = CAShapeLayer()
        viewBorder.strokeColor = UIColor.black.cgColor
        viewBorder.lineDashPattern = [1, 1]
        viewBorder.frame = self.bounds
        viewBorder.fillColor = nil
        viewBorder.path = UIBezierPath(rect: self.bounds).cgPath
        self.layer.addSublayer(viewBorder)
    }
    
    func roundCorners(corners: UIRectCorner, radius: CGFloat) {
        let path = UIBezierPath(roundedRect: bounds, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        let mask = CAShapeLayer()
        mask.path = path.cgPath
        layer.mask = mask
    }
    
        func dropShadow(scale: Bool = true) {
            layer.masksToBounds = false
            layer.shadowColor = UIColor.lightGray.cgColor
            layer.shadowOpacity = 0.2
            layer.shadowOffset = .zero
            layer.shadowRadius = 10
            layer.shouldRasterize = true
            layer.rasterizationScale = scale ? UIScreen.main.scale : 1
        }
        func setBlurView()
        {
//            DispatchQueue.main.async {
                let blurEffect = UIBlurEffect(style: UIBlurEffect.Style.dark)
                let blurEffectView = UIVisualEffectView(effect: blurEffect)
                blurEffectView.alpha = 0.7
                blurEffectView.frame = self.bounds
                blurEffectView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
                blurEffectView.tag = 33321
                self.addSubview(blurEffectView)
//            }
        }
        func removeBlurView()
        {
//            DispatchQueue.main.async {
                if let foundView = self.viewWithTag(33321) {
                    foundView.removeFromSuperview()
                }
//            }
        }
    
}




