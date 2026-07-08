//
//  RegisterViewController.swift
//  Grand-Hotel
//
//  Created by Mohammed on 08/07/2026.
//

import UIKit
import CoreData

class RegisterViewController: UIViewController {
    @IBOutlet weak var emailTextField: UITextField!
    
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    
    
    
    
    
    @IBAction func registerPressed(_ sender: UIButton) {
        

        let context = CoreDataManager.shared.context
           
           let email = emailTextField.text ?? ""
           let password = passwordTextField.text ?? ""
           let name = nameTextField.text ?? ""
           
           let request: NSFetchRequest<User> = User.fetchRequest()
           request.predicate = NSPredicate(format: "email == %@", email)
           
           do {
               let result = try context.fetch(request)
               
               if result.isEmpty {
                   
                   let user = User(context: context)
                   
                   user.email = email
                   user.password = password
                   user.fullName = name
                   
                   CoreDataManager.shared.save()
                   
                   print("User Saved")
                   print(user.email ?? "")
                   print(user.password ?? "")
                   
                   performSegue(withIdentifier: "BackToLogin", sender: self)
                   
               } else {
                   
                   print("Email already exists")
               }
               
           } catch {
               print("Error fetching users: \(error)")
           }
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
