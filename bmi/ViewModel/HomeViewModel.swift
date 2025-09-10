//
//  HomeViewModel.swift
//  bmi
//
//  Created by Felipe Santos on 09/09/25.
//

import UIKit
import CoreData

class HomeViewModel {
    
    // MARK: - Properties
    var bmis: [BMIEntity] = []
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    // MARK: - CRUD
    func saveBMI(_ bmi: BMI) {
        let newBMI = BMIEntity(context: context)
        newBMI.weight = bmi.weight
        newBMI.height = bmi.height
        newBMI.result = bmi.result
        newBMI.timeStamp = Date()
        do {
            try context.save()
        } catch {
            print("Erro ao salvar o BMI: \(error)")
        }
    }
    
    func fetchBMIs() {
        let request: NSFetchRequest<BMIEntity> = BMIEntity.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "timeStamp", ascending: false)]
        
        do {
            let bmis = try context.fetch(request)
            print("✅ BMIs encontrados: \(bmis.count)")
            self.bmis = bmis
        } catch {
            print("❌ Erro ao buscar BMIs: \(error.localizedDescription)")
        }
    }
}
