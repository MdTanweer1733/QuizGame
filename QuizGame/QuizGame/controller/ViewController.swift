//
//  ViewController.swift
//  QuizGame
//
//  Created by Tanweer Alam on 02/09/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var quizLabel: UILabel!
    
    @IBOutlet weak var choiceButton1: UIButton!
    @IBOutlet weak var choiceButton2: UIButton!
    
    
    var question = Question()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        styleButton(choiceButton1)
        styleButton(choiceButton2)
        
        
        showQuestion()
        
    }
    
    func styleButton(_ button: UIButton){
        button.backgroundColor = UIColor.systemBrown
        button.setTitleColor(.black, for: .normal)
        button.layer.cornerRadius = 12
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.2
        button.layer.shadowOffset = CGSize(width: 0, height: 3)
        button.layer.shadowRadius = 5
        
    }
    func showQuestion() {
        quizLabel.text = question.currentQuestionText()
        choiceButton1.setTitle(question.currentAnswers()[0], for: .normal)
        choiceButton2.setTitle(question.currentAnswers()[1], for: .normal)
        
        choiceButton1.backgroundColor = .systemBrown
        choiceButton2.backgroundColor = .systemBrown
    }
    
    
    @IBAction func tabButton(_ sender: UIButton) {
        
        let selectedAnswer = sender.currentTitle ?? ""
        
        if selectedAnswer == question.currentCorrectAnswer() {
            sender.backgroundColor = .systemGreen
        } else {
            sender.backgroundColor = .systemRed
        }
       // Timer.scheduledTimer(timeInterval: 0.2, target: self,selector: #selector(UpdateUI), userInfo: nil, repeats: false)
        
        // Load next question after 1 second
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.question.nextQuestion()
            self.showQuestion()
            
        }
        
    }
}
