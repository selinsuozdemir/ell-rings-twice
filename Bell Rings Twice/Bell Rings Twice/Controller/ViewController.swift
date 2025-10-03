//
//  ViewController.swift
//  Bell Rings Twice
//
//  Created by Selin Su Özdemir on 29.07.2025.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var labelTitle: UILabel!
    @IBOutlet weak var firstChoice: UIButton!
    @IBOutlet weak var secondChoice: UIButton!
    
    var storyBrain = StoryBrain()
    
    @IBAction func choiceSelected(_ sender: UIButton) {
        let userChoice = sender.currentTitle!
        storyBrain.updateStory(userChoice)
        updateUI()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        updateUI()
    }

    func updateUI() {
        labelTitle.text = storyBrain.getStoryText()
        firstChoice.setTitle(storyBrain.getFirstChoice(), for: .normal)
        secondChoice.setTitle(storyBrain.getSecondChoice(), for: .normal)
    }

}

