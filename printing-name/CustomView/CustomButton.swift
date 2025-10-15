//
//  CustomButton.swift
//  printing-name
//
//  Created by Nurgazy Zhangozy on 15.10.2025.
//

import UIKit
 
class CustomButton: UIButton{
    override init(frame: CGRect) {
        super.init(frame: frame)
        setUpButtton()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setUpButtton(){
        setTitleColor(.white, for: .normal)
        backgroundColor = .gray
        layer.cornerRadius = 5
        titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
    }
}
