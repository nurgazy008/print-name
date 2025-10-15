//
//  CustomTextField.swift
//  printing-name
//
//  Created by Nurgazy Zhangozy on 15.10.2025.
//

import UIKit

class CustomTextField: UITextField {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupTextField()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupTextField() {
        textColor = .black
        font = UIFont.systemFont(ofSize: 14)
        borderStyle = .roundedRect
        placeholder = "Введите текст"
        backgroundColor = .white
        layer.cornerRadius = 8
        layer.borderWidth = 1
        layer.borderColor = UIColor.systemGray4.cgColor
    }

    func shake() {
        let shakeAnimation = CABasicAnimation(keyPath: "position")
        shakeAnimation.duration = 0.07
        shakeAnimation.repeatCount = 4
        shakeAnimation.autoreverses = true
        shakeAnimation.fromValue = NSValue(cgPoint: CGPoint(x: center.x, y: center.y))
        shakeAnimation.toValue = NSValue(cgPoint: CGPoint(x: center.x + 10, y: center.y))  
        layer.add(shakeAnimation, forKey: "position")
    }
}
