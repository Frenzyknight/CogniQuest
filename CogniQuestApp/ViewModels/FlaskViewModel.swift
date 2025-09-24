//
//  FlaskViewModel.swift
//  CogniQuestApp
//
//  Created by Gaurav Ganju on 24/04/24.
//

import Foundation
import SwiftUI


class FlaskViewModel: ObservableObject {
    @Published var results = ""
    func predictImage(image: UIImage){
        guard let imageData = image.pngData() else {
            return
        }
        guard let url = URL(string: "http://127.0.0.1:5000/api") else {
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let boundary = UUID().uuidString
        let clrf = "\r\n"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        var body = Data()
        body.append("--\(boundary)")
        body.append(clrf)
        body.append("Content-Disposition: form-data; name=\"file\"; filename=\"image.png\"")
        body.append(clrf)
        body.append("Content-Type: image/png")
        body.append(clrf)
        body.append(clrf)
        body.append(imageData)
        body.append(clrf)
        body.append("--\(boundary)--")
        body.append(clrf)
        request.httpBody = body
        let task = URLSession.shared.dataTask(with: request) { [weak self] data, _, error in
//                 Handle the server response here
            guard let data = data, error == nil else {
                return
            }
            // Process the response data
//                if let data = data {
//                    let responseString = String(data: data, encoding: .utf8)
//                    print("Response: \(responseString ?? "")")
//                    
//                }
            do {
                let responseString = String(data: data, encoding: .utf8)
                DispatchQueue.main.async {
                    self?.results = responseString ?? "NIL"
                }
            }
        }
        task.resume()
        // Start the URLSession task
        
    }
}

