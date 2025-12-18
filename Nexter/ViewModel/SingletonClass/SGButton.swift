

import UIKit

@IBDesignable
class SGButton: UIButton {

    @IBInspectable
    public var corner_Radius: CGFloat = 2.0 {
        didSet {
              self.layer.cornerRadius = self.corner_Radius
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
        
}
