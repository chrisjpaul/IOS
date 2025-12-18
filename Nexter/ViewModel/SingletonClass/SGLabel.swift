
import UIKit

class SGLabel: UILabel {

    // corner layer corner  circular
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

}
