//
//  UIView+Pin.swift
//  Shakirov_IOS_HW1
//
//  Created by Ирек Шакиров on 16.09.2025.
//

import UIKit

public extension UIView {
    func pinleft(to otherView: UIView, _ const: Double = 0){
        translatesAutoresizingMaskIntoConstraints = false
        leadingAnchor.constraint(equalTo: otherView.leftAnchor, constant: const).isActive = true
    }
    
    func pinRight(to otherView: UIView, _ const: Double = 0){
        translatesAutoresizingMaskIntoConstraints = false
        trailingAnchor.constraint(equalTo: otherView.rightAnchor, constant: const).isActive = true
    }
    
    func pinBottom(to otherView: UIView, _ const: Double = 0){
        translatesAutoresizingMaskIntoConstraints = false
            bottomAnchor.constraint(equalTo: otherView.bottomAnchor, constant: const).isActive = true
    }
    
    func pinTop(to otherView: UIView, _ const: Double = 0){
        translatesAutoresizingMaskIntoConstraints = false
            topAnchor.constraint(equalTo: otherView.topAnchor, constant: const).isActive = true
    }
    
    func pinCenterX(to otherView: UIView, _ const: Double = 0){
        translatesAutoresizingMaskIntoConstraints = false
            centerXAnchor.constraint(equalTo: otherView.centerXAnchor, constant: const).isActive = true
    }
    
    func pinCenterY(to otherView: UIView, _ const: Double = 0){
        translatesAutoresizingMaskIntoConstraints = false
            centerYAnchor.constraint(equalTo: otherView.centerYAnchor, constant: const).isActive = true
    }
}
