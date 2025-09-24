//
//  Question.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 06/02/24.
//

import Foundation

class Question: Identifiable, Codable {
    let questionText: String
    let questionType: String
    let accuracy: Int
    
    init(questionText: String, questionType: String, accuracy: Int) {
        self.questionText = questionText
        self.questionType = questionType
        self.accuracy = accuracy

    }
    enum CodingKeys: CodingKey {
        case questionText
        case questionType
        case accuracy
    }
}
    
