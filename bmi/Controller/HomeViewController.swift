//
//  ViewController.swift
//  bmi
//
//  Created by Felipe Santos on 07/09/25.
//

import UIKit
import CoreData

class HomeViewController: UIViewController {
    
    // MARK: - Properties
    private var homeView = HomeView()
    private var homeViewModel = HomeViewModel()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        navigationItem.title = "IMC"
        
        navigationController?.navigationBar.prefersLargeTitles = true
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .action, target: self, action: #selector(tableTapped))
        
        homeView.calculateButton.addTarget(self, action: #selector(addTapped), for: .touchUpInside)
        
        homeView.heightTextField.delegate = self
        homeView.weightTextField.delegate = self
        
        setupUI()
    }
    
    // MARK: - Actions
    @objc private func addTapped() {
        guard
            let heightText = homeView.heightTextField.text?.replacingOccurrences(of: ",", with: "."),
            let weightText = homeView.weightTextField.text?.replacingOccurrences(of: ",", with: "."),
            let height = Double(heightText),
            let weight = Double(weightText),
            height > 0
        else {
            homeView.resultLabel.text = "Altura ou peso inválidos"
            homeView.resultLabel.textColor = .systemRed
            return
        }
        let resul = weight / (height * height)
        let bmi = BMI(weight: weight, height: height, result: resul)
        homeViewModel.saveBMI(bmi)
        homeView.resultLabel.textColor = .black
        homeView.resultLabel.text = String(format: "%.2f", resul)
        print("IMC: \(resul)")
    }
    
    @objc private func tableTapped() {
        let tableViewController = TableViewController()
        navigationController?.pushViewController(tableViewController, animated: true)
    }
    
    // MARK: - Setup UI
    private func setupUI() {
        view.addSubview(homeView)
        homeView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate( [
            homeView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            homeView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            homeView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            homeView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
    }
    
    // MARK: - Touches
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        view.endEditing(true)
    }
}

// MARK: - UITextFieldDelegate
extension HomeViewController: UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == homeView.heightTextField {
            homeView.weightTextField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        return true
    }
}
