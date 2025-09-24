//
//  HardQuizView.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 17/01/24.
//

import SwiftUI
import SceneKit
import QuickLook
import Vision

struct HardQuizView: View {
    @State private var lines: [Line] = []
    @State var question: Question
    @State private var url: URL?
    @State private var activeAlert: ActiveAlert = .second
    @State private var showAlert = false
    @State var answer = "ille"
    private let firestoreManager = FirestoreManager()

    func ocrHard(image: UIImage) async{
        if let cgImage = image.cgImage {
            
            // Request handler
            let handler = VNImageRequestHandler(cgImage: cgImage)
            
            let recognizeRequest = VNRecognizeTextRequest { (request, error) in
                
                // Parse the results as text
                guard let result = request.results as? [VNRecognizedTextObservation] else {
                    return
                }
                
                // Extract the data
                let stringArray = result.compactMap { result in
                    result.topCandidates(1).first?.string
                }
                
                // Update the UI
                DispatchQueue.main.async {
                    answer = stringArray.joined(separator: "\n")
                    
                    
                }
            }
            // Process the request
            recognizeRequest.recognitionLevel = .accurate
            do {
                try handler.perform([recognizeRequest])
            } catch {
                print(error)
            }
        }
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color("Background")
                    .ignoresSafeArea()
                VStack {
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Hard")
                                .font(.custom("Bungee-Regular", size: 40))
                                .foregroundStyle(Color("AppGreen"))
                            Text("Quiz")
                                .font(.custom("Bungee-Regular", size: 40))
                                .foregroundStyle(Color("AppYellow"))
                        }
                        Spacer()
                        Button {
                            url = Bundle.main.url(forResource: "\(question.questionText)", withExtension: "usdz")
                        } label: {
                            Image("arkit")
                                .resizable()
                                .frame(width: 68, height: 36)
                                .clipShape(RoundedRectangle(cornerRadius: 10,style: .continuous))
                                .overlay(
                                       RoundedRectangle(cornerRadius: 10)
                                           .stroke(.blue, lineWidth: 2)
                                )
                        }
                        .quickLookPreview($url)
                    }
                    .frame(width: getWidth() - 32)
                    Spacer(minLength: 32)
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .foregroundStyle(.white)
                            .shadow(radius: 5, y: 4)
                        SceneView(scene: SCNScene(named: "\(question.questionText).usdz"), options: [.autoenablesDefaultLighting, .allowsCameraControl])
                            .frame(width: getWidth() - 32, height: 140)
                    }
                    .frame(width: getWidth() - 32, height: 180)
                    Spacer(minLength: 16)
                    Text("Draw the observed object below")
                        .font(.custom("NotoSans-Medium", size: 16))
                        .frame(width: getWidth() - 32, alignment: .leading)
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .foregroundStyle(Color("Scribble"))
                        let scribbleView = Canvas { ctx, size in
                            for line in lines {
                                var path = Path()
                                path.addLines(line.points)
                                ctx.stroke(path, with: .color(line.color), style: StrokeStyle(lineWidth: 5, lineCap: .round, lineJoin: .round))
                            }
                        }
                            .gesture(
                                DragGesture(minimumDistance: 0, coordinateSpace: .local)
                                    .onChanged({value in
                                        let position = value.location
                                        if value.translation == .zero {
                                            lines.append(Line(points: [position], color: Color("AppGreen")))
                                        } else {
                                            guard let lastIdx = lines.indices.last else {
                                                return
                                            }
                                            lines[lastIdx].points.append(position)
                                        }
                                    })
                            )
                        scribbleView
                    }
                    .frame(width: getWidth() - 32, height: 275)


                    Spacer()
                    HStack() {
                        Button("Clear") {
                            //clear action
                            lines = []
//                            scribbleView.clearLines()
                        }
                        .frame(width: 80, height: 40)
                        .foregroundStyle(Color.black)
                        .background(Color("AppRed"))
                        .font(.custom("NotoSans-Regular", size: 16))
                        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        Spacer()
                        Button("Skip") {
                            //skip action
                            question = QuestionViewModel().getHard()
                        }
                        .frame(width: 80, height: 40)
                        .foregroundStyle(Color.black)
                        .background(Color("AppYellow"))
                        .font(.custom("NotoSans-Regular", size: 16))
                        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        
                        Spacer()
                        Button("Submit") {
                            //submit action
                            let capture = snapshot()
                            let uid = AuthViewModel().auth.currentUser?.uid
                            Task {
                                await ocrHard(image: capture)
                                print(answer)
                                if answer == question.questionText {
                                    self.activeAlert = .first
                                    await firestoreManager.saveAnswer(uid: uid ?? "1234", question: question)
                                    lines = []
                                    question = QuestionViewModel().getHard()

                                } else {
                                    self.activeAlert = .second
                                    lines = []
                                    question = QuestionViewModel().getHard()
                                }
                                self.showAlert = true
                            }
//                            UIImageWriteToSavedPhotosAlbum(capture, nil, nil, nil)
                            
                        }
                        .frame(width: 80, height: 40)
                        .foregroundStyle(Color.black)
                        .background(Color("AppGreen"))
                        .font(.custom("NotoSans-Regular", size: 16))
                        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                    .frame(width: getWidth() - 32)
                    .offset(y: -8)
                    .toolbar(.hidden, for: .tabBar)
                    .alert(isPresented: $showAlert) {
                        switch activeAlert {
                        case .first:
                            return Alert(title: Text("Correct Answer 🥳"), message: Text("Your answer was correct for this question. Keep it up !"), dismissButton: .default(Text("Next Question")))
                        case .second:
                            return Alert(title: Text("Oops Try Again 🙃"), message: Text("Go ahead give another question a try"), dismissButton: .default(Text("Next Question")))
                        }
                    }
                }
            }
        }
    }
    @MainActor func snapshot() -> UIImage {
            let imagerenderer = ImageRenderer(content: ScribbleView(lines: lines))
        return imagerenderer.uiImage!
    }}

#Preview {
    HardQuizView(question: QuestionViewModel().getHard())
}
