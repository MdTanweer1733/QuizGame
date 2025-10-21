//
//  Quiz.swift
//  QuizGame
//
//  Created by Tanweer Alam on 04/09/25.
//
struct play{
    let question: String
    let answer: [String]
    let correctAnswer: String
    
    
    init(question: String, answer: [String], correctAnswer: String) {
        self.question = question
        self.answer = answer
        self.correctAnswer = correctAnswer
    }
}
