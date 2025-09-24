//
//  ResultsView.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 16/01/24.
//

import SwiftUI
import QuickLook
import FirebaseFirestore

struct ResultsView: View {
    @ObservedObject private var vm = resultsViewModel()

//    @State private var results: [Question]
//    let db = Firestore.firestore()
//
//    func getData() async {
//        let uid = AuthViewModel().auth.currentUser?.uid
//            db.collection("Users").document(uid ?? "1234").collection("Results").addSnapshotListener { (querySnapshot, error) in
//                guard let documents = querySnapshot?.documents else {
//                    print("no documents")
//                    return
//                }
//                DispatchQueue.main.async {
//                    
//                }
//                
//            }            
//            print("Data success")
//    }

    var body: some View {
        NavigationStack {
            ZStack{
                Color("Background")
                    .ignoresSafeArea()
                VStack(alignment: .center) {
                    Text("Easy")
                        .font(.custom("Bungee-Regular", size: 40))
                        .foregroundStyle(Color("AppGreen"))
                        .frame(width: getWidth() - 32, alignment: .leading)
                        .offset(y: 32)

                    Text("Quiz")
                        .font(.custom("Bungee-Regular", size: 40))
                        .foregroundStyle(Color("AppYellow"))
                        .frame(width: getWidth() - 32, alignment: .leading)
                        .offset(y: 32)

                    Spacer(minLength: 20)
                    Text("Results History")
                        .font(.custom("Noto-Sans-Medium", size: 14))
                        .foregroundStyle(Color("AppGray"))
                        .frame(width: getWidth() - 32, alignment: .leading)
                        .offset(y: 32)

                    List(vm.results) { result in
                        VStack(alignment: .leading) {
                            HStack {
                                Text("\(result.questionType)")
                                    .padding(.leading)
                                    .padding(.trailing)
                                    .font(.custom("NotoSans-Medium", size: 17))

                                Spacer()
                                Text("\(result.accuracy) %")
                                    .font(.custom("NotoSans-Light", size: 17))
                                    .padding(.leading)
                                    .padding(.trailing)
                            }
                        }
                        .frame(width: getWidth() - 32)

                    }
                    .scrollContentBackground(.hidden)
                    .shadow(radius: 5, y: 4)
                    
                }
            }
           
       
        }
        .onAppear {
            let uid = AuthViewModel().auth.currentUser?.uid
            vm.fetchData(uid: uid ?? "1234")
        }
    }
}

#Preview {
    ResultsView()
}
