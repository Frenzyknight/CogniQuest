//
//  ResultsViewModel.swift
//  CogniQuestApp
//
//  Created by Gaurav Ganju on 16/05/24.
//

import Foundation
import FirebaseFirestore
class resultsViewModel: ObservableObject {
    @Published var results: [Question] = []
    let db = Firestore.firestore()
    func fetchData(uid: String) {
        db.collection("Users").document(uid).collection("Results").addSnapshotListener { (querySnapshot, error) in
            guard let documents = querySnapshot?.documents else {
                print("no documents")
                return
            }
            
            self.results = documents.map { (queryDocumentSnapshot) -> Question in
                let data = queryDocumentSnapshot.data()
                let text = data["questionText"] as? String ?? ""
                let difficulty = data["questionType"] as? String ?? ""
                let accuracy = data["accuracy"] as? Int ?? 0
                return Question(questionText: text, questionType: difficulty, accuracy: accuracy)
            }
        }
    }
}
