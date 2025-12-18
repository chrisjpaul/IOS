

import UIKit

@IBDesignable
class SGTextField: UITextField {

   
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
    
    @IBInspectable
    public var LeftPadding : CGFloat = 10.0
    {
        didSet {
            let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: LeftPadding, height: self.frame.size.height))
            self.leftView = paddingView
            self.leftViewMode = .always
        }
    }
    

    // Provides left padding for images
        override func rightViewRect(forBounds bounds: CGRect) -> CGRect {
            var textRect = super.rightViewRect(forBounds: bounds)
            textRect.origin.x += rightPadding
            return textRect
        }

        @IBInspectable var rightImage: UIImage? {
            didSet {
                updateView()
            }
        }

        @IBInspectable var rightPadding: CGFloat = 0

        @IBInspectable var color: UIColor = UIColor.lightGray {
            didSet {
                updateView()
            }
        }

        func updateView() {
            if let image = rightImage {
                rightViewMode = UITextField.ViewMode.always
                
                let x = self.frame.size.width - 40
                
                let imageView = UIImageView(frame: CGRect(x: x, y: 0, width: 16, height: 8))
                imageView.contentMode = .scaleAspectFit
                imageView.image = image
                // Note: In order for your image to use the tint color, you have to select the image in the Assets.xcassets and change the "Render As" property to "Template Image".
                imageView.tintColor = color
                rightView = imageView
            } else {
                rightViewMode = UITextField.ViewMode.never
                rightView = nil
            }

            // Placeholder text color
            attributedPlaceholder = NSAttributedString(string: placeholder != nil ?  placeholder! : "", attributes:[NSAttributedString.Key.foregroundColor: color])
    }

    
}
