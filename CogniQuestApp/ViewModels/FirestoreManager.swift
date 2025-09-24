//
//  FirestoreManager.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 11/03/24.
//

import Foundation
import FirebaseFirestore

class FirestoreManager {
    let db = Firestore.firestore()
    func saveAnswer(uid: String, question: Question) async {
        print(uid)
        let newQuestion = Question(questionText: question.questionText, questionType: question.questionType, accuracy: Int.random(in: 60..<80))
        print("accessed")
            do {
                try db.collection("Users").document(uid).collection("Results").document().setData(from: newQuestion)
                print("Data success")
            } catch let error {
              print("Error writing city to Firestore: \(error)")
            }
    }

//    func loadData(uid: String?) {
//        if let user = uid {
//            for question in questions {
//                db.collection("Users").document(user).collection("Questions").addDocument(data: [
//                    "questionText": question.questionText,
//                    "questionType": question.questionType,
//                    "accuracy": question.accuracy
//                ])
//            }
//        }
//    }
    
 
}
