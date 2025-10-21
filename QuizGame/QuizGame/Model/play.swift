//
//  play.swift
//  QuizGame
//
//  Created by Tanweer Alam on 04/09/25.
//
/*struct Question {
    let quiz = [
        play(question: 20900 + 45000, answer: ["54000", "65090"], correctAnswer: "65900"),
        play(question: 350000 + 540000, answer: ["350000", "890000"], correctAnswer: "890000"),
        play(question: 786000 + 236500, answer: ["1500000", "10000000"], correctAnswer: "1022500")
    ]
}
   var currentQuestionIndex = 0

    func currentQuestionText() -> String {
        return quiz[currentQuestionIndex].question
    }
    
    // Get current answers
    func currentAnswers() -> [String] {
        return quiz[currentQuestionIndex].answer
    }
    
    // Get correct answer
    func currentCorrectAnswer() -> String {
        return quiz[currentQuestionIndex].correctAnswer
    }*/

struct Question {
    let quiz = [
        play(question: "20900 + 45000", answer: ["54000", "65090"], correctAnswer: "65900"),
        play(question: "350000 + 540000", answer: ["350000", "890000"], correctAnswer: "890000"),
        play(question: "786000 + 236500", answer: ["1500000", "10000000"], correctAnswer: "1022500")
    ]
    
    var currentQuestionIndex = 0
    
    
    func currentQuestionText() -> String {
        return "What is \(quiz[currentQuestionIndex].question)?"
    }
  
    func currentAnswers() -> [String] {
        return quiz[currentQuestionIndex].answer
    }
    
   
    func currentCorrectAnswer() -> String {
        return quiz[currentQuestionIndex].correctAnswer
    }
    
    // Move to next question
    mutating func nextQuestion() {
        currentQuestionIndex += 1
        if currentQuestionIndex >= quiz.count {
            currentQuestionIndex = 0
        }
    }
}

