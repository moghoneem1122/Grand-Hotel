//
//  ViewController.swift
//  Grand-Hotel
//
//  Created by Mohammed on 06/07/2026.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var boldLabel: UILabel!
    @IBOutlet weak var displayedImage: UIImageView!
    @IBOutlet weak var secondaryTextLabel: UILabel!
    @IBOutlet weak var pageControl: UIPageControl!
    @IBOutlet weak var continueButton: UIButton!
    var current = 0
    

      let boldLabelText = [
          "LLuxury and Comfort, Just a Tap Away",
          "Welcome to Grand Hotel",
          "Where memories are made"
      ]
    
    let secondaryTextLabelText = [
        "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem . ",
        "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem . ",
        "Lorem Ipsum is simply dummy text of the printing and typesetting industry."]

      let backgroundImages: [UIImage] = [
          UIImage(named: "FirstSlide")!,
          UIImage(named: "SecondSlide")!,
          UIImage(named: "ThirdSlide")!
      ]

      private let gradientLayer = CAGradientLayer()

      override func viewDidLoad() {
          super.viewDidLoad()
    
          
          pageControl.numberOfPages = backgroundImages.count
          pageControl.currentPage = current

          updateUI()
      }

      override func viewDidLayoutSubviews() {
          super.viewDidLayoutSubviews()

          gradientLayer.removeFromSuperlayer()

          gradientLayer.frame = displayedImage.bounds
          gradientLayer.colors = [
              UIColor.clear.cgColor,
              UIColor.black.withAlphaComponent(0.35).cgColor,
              UIColor.black.withAlphaComponent(0.85).cgColor
          ]

          gradientLayer.locations = [0.0, 0.5, 1.0]

          displayedImage.layer.addSublayer(gradientLayer)
      }
    
    

      func updateUI() {
          if current == backgroundImages.count - 1 {
              continueButton.setTitle("Get Started", for: .normal)
          } else {
              continueButton.setTitle("Continue", for: .normal)
          }

          boldLabel.text = boldLabelText[current]
          secondaryTextLabel.text = secondaryTextLabelText[current]
          displayedImage.image = backgroundImages[current]
          pageControl.currentPage = current
      }

      @IBAction func pageControlChanged(_ sender: UIPageControl) {

          current = sender.currentPage
          updateUI()
      }
    
    @IBAction func continueClocked(_ sender: UIButton) {
        if current+1 < backgroundImages.count {
            current += 1
            updateUI()
        }
        
        else {
            performSegue(withIdentifier: "ToLogin", sender: sender)
        }
        
    }
}
