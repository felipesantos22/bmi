//
//  HomeView.swift
//  bmi
//
//  Created by Felipe Santos on 07/09/25.
//

import UIKit

class HomeView: UIView {
    
    // MARK: - UI Elements
    lazy var weightTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Peso (kg)"
        textField.borderStyle = .roundedRect
        textField.keyboardType = .decimalPad
        return textField
    }()
    
    lazy var heightTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Altura (cm)"
        textField.borderStyle = .roundedRect
        textField.keyboardType = .decimalPad
        return textField
    }()
    
    lazy var calculateButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Calcular", for: .normal)
        button.backgroundColor = .black
        button.tintColor = .white
        button.layer.cornerRadius = 5
        return button
    }()
    
    lazy var resultLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 30, weight: .bold)
        label.text = "0.0"
        return label
    }()
    
    lazy var resultImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "imc"))
        imageView.contentMode = .scaleToFill
        imageView.layer.cornerRadius = 8
        return imageView
    }()
    
    // MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemGray6
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup UI
    private func setupUI() {
        [weightTextField, heightTextField, calculateButton, resultLabel, resultImageView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            weightTextField.topAnchor.constraint(equalTo: topAnchor, constant: 20),
            weightTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            weightTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            weightTextField.heightAnchor.constraint(equalToConstant: 50),
            
            heightTextField.topAnchor.constraint(equalTo: weightTextField.bottomAnchor, constant: 20),
            heightTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            heightTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            heightTextField.heightAnchor.constraint(equalToConstant: 50),
            
            calculateButton.topAnchor.constraint(equalTo: heightTextField.bottomAnchor, constant: 20),
            calculateButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            calculateButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            calculateButton.heightAnchor.constraint(equalToConstant: 50),
            
            resultLabel.topAnchor.constraint(equalTo: calculateButton.bottomAnchor, constant: 20),
            resultLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            resultImageView.topAnchor.constraint(equalTo: resultLabel.bottomAnchor, constant: 15),
            resultImageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            resultImageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            resultImageView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}
