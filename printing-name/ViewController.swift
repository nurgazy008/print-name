//
//  ViewController.swift
//  printing-name
//
//  Created by Nurgazy Zhangozy on 15.10.2025.
//

import UIKit

class ViewController: UIViewController {
    var label = CustomLabel()
    var labe2 = CustomLabel2()
    var button = CustomButton()
    var textfield = CustomTextField()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupConstraints()
    }
    
    private func setupUI() {
        view.addSubview(label)
        view.addSubview(labe2)
        view.addSubview(button)
        view.addSubview(textfield)
        
        label.text = "Welcome"
        labe2.text = "Hello, "
        button.setTitle("Нажми меня", for: .normal)
        
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        
        label.translatesAutoresizingMaskIntoConstraints = false
        labe2.translatesAutoresizingMaskIntoConstraints = false
        button.translatesAutoresizingMaskIntoConstraints = false
        textfield.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -20),
            
            labe2.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 20),
            labe2.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            labe2.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 20),
            labe2.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -20),
            
            textfield.topAnchor.constraint(equalTo: labe2.bottomAnchor, constant: 30),
            textfield.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textfield.widthAnchor.constraint(equalToConstant: 250),
            textfield.heightAnchor.constraint(equalToConstant: 40),
            
            button.topAnchor.constraint(equalTo: textfield.bottomAnchor, constant: 30),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.widthAnchor.constraint(equalToConstant: 150),
            button.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    @objc private func buttonTapped() {
        guard let text = textfield.text, !text.isEmpty else {
            textfield.shake()
            return
        }
        
        labe2.text = "Вы ввели: \(text)"
        
        textfield.text = ""
        
        textfield.resignFirstResponder()
    }
}
