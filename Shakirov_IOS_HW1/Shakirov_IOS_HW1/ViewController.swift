//
//  ViewController.swift
//  Shakirov_IOS_HW1
//
//  Created by Ирек Шакиров on 15.09.2025.
//

import UIKit


//MARK: UIColor Extension
extension UIColor {
    convenience init(hex: String) {
        let hex = hex.dropFirst()
        var rgbValue: UInt64 = 0
        Scanner(string: String(hex)).scanHexInt64(&rgbValue)
        
        self.init(
            red: CGFloat((rgbValue >> 16) & 0xFF) / 255,
            green: CGFloat((rgbValue >> 8) & 0xFF) / 255,
            blue: CGFloat(rgbValue & 0xFF) / 255,
            alpha: 1
        )
    }
}

//MARK: Constants
private enum Constants {
    static let CornerRadiusRange: CGFloat = 25
    static let animationDuration: TimeInterval = 1
}

class ViewController: UIViewController {
    
    @IBOutlet var views: [UIView]!
    
    //MARK: Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    
    //MARK: Useful features
    func generateRandomHexColor() -> String {
        return String(format: "#%06X", Int.random(in: 0...0xFFFFFF))
    }
    
    func randomizeCorners(for views: [UIView]) {
        for view in views {
            view.layer.cornerRadius = .random(in: 0...Constants.CornerRadiusRange)
        }
    }
    
    
    //MARK: Actions
    @IBAction func buttonWasPressed(_ sender: Any) {
        let button = sender as? UIButton
        button?.isEnabled = false
        
        var set = Set<String>()
        while set.count < views.count {
            set.insert(generateRandomHexColor())
        }
        
        UIView.animate(
            withDuration: Constants.animationDuration,
            animations: {
                for view in self.views {
                    //тут мы 100% гарантиурем, что сет будет не пустой, так как мы его заполняем 47-50 строчки
                    //поэтому такая "грубая" распаковка
                    view.backgroundColor = UIColor(hex: set.popFirst()!)
                    view.layer.cornerRadius = .random(in: 0...Constants.CornerRadiusRange)
                }
            },
            completion: { _ in
                button?.isEnabled = true
            }
        )
    }
}
