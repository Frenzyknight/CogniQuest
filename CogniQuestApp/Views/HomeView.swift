//
//  HomeView.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 16/01/24.
//

import SwiftUI

struct HomeView: View {
    var questionViewModel = QuestionViewModel()
    var wordList = WordList()
    @State var word: Words
    @State private var url: URL?
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color("Background")
                    .ignoresSafeArea()
                VStack {
                    VStack(alignment: .leading) {
                        Text("Welcome")
                            .font(.custom("Bungee-Regular", size: 40))
                            .foregroundStyle(Color("AppGreen"))
                        Text("User")
                            .font(.custom("Bungee-Regular", size: 40))
                            .foregroundStyle(Color("AppYellow"))
                    }
                    .offset(y: 32)
                    .frame(width: getWidth() - 32, alignment: .leading)
                    List {
                        Section {
                            NavigationLink(destination: EasyQuizView(question: questionViewModel.getEasy())) {
                                EasyTableViewCell()
                            }
                            NavigationLink(destination: MediumQuizView(question: questionViewModel.getMedium())) {
                                MediumTableViewCell()
                            }
                            NavigationLink(destination: HardQuizView(question: questionViewModel.getHard())) {
                                HardTableViewCell()
                            }
                            .frame(height: 48)
                        }
                    header: {
                        Text("Choose Quiz Level Below")
                            .font(.custom("Noto-Sans-Medium", size: 14))
                            .foregroundStyle(Color("AppGray"))
                    }
                    }
                    .scrollDisabled(true)
                    .shadow(radius: 5, y: 4)
                    .scrollContentBackground(.hidden)
                    .frame(height: 250)
                    .offset(y:32)

                    List {
                        Section {
                            ARTableViewCell(title: word.word, description: word.description)
                                .quickLookPreview($url)
                                .onTapGesture {
                                    url = Bundle.main.url(forResource: "\(word.word)", withExtension: "usdz")
                                }
                            
                        } header: {
                            Text("Word of the Day")
                                .font(.custom("NotoSans-Medium", size: 14))
                                .foregroundStyle(Color("AppGray"))
                        }
                    }
                    .shadow(radius: 5, y: 2)
                    .scrollContentBackground(.hidden)
                    .frame(height: 160)
                    .offset(y: 32)
                }
            }
        }
        .onAppear {
            word = wordList.getWord()
        }

    }
}
#Preview {
    HomeView(word: Words(word: "CAR", description: "sample"))
}
