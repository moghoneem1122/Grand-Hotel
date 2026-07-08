//
//  CoreDataManager.swift
//  Grand-Hotel
//
//  Created by Mohammed on 08/07/2026.
import UIKit
import CoreData

class CoreDataManager {

    static let shared = CoreDataManager()

    private init() {}

    var context: NSManagedObjectContext {
        (UIApplication.shared.delegate as! AppDelegate)
            .persistentContainer
            .viewContext
    }

    func save() {
        do {
            try context.save()
        } catch {
            print(error.localizedDescription)
        }
    }
}
