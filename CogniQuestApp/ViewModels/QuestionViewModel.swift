//
//  QuestionViewModel.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 18/02/24.
//

import Foundation
import SwiftUI

class QuestionViewModel {
    var questions = StoredQuestions()
    func getEasy() -> Question {
        return questions.easyQuestions[Int.random(in: 1..<26)]
    }
    func getMedium() -> Question {
        return questions.mediumQuestion[Int.random(in: 1..<26)]
    }
    func getHard() -> Question {
        return questions.hardQuestions[Int.random(in: 1..<26)]
    }
}
