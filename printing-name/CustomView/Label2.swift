//
//  Label2.swift
//  printing-name
//
//  Created by Nurgazy Zhangozy on 15.10.2025.
//

import UIKit


class CustomLabel2: UILabel{
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setUpLabel()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setUpLabel(){
        textColor = .black
        font = UIFont.systemFont(ofSize: 20, weight: .regular)
        numberOfLines = 0
        lineBreakMode = .byWordWrapping
    }
}
