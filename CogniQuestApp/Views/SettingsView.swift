//
//  SettingsView.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 16/01/24.
//

import SwiftUI

struct SettingsView: View {
    @State private var toggleSwitch: Bool = false
    @EnvironmentObject private var authViewModel: AuthViewModel
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color("Background")
                    .ignoresSafeArea()
                VStack {
                    VStack(alignment: .leading) {
                        Text("Your")
                            .font(.custom("Bungee-Regular", size: 40))
                            .foregroundStyle(Color("AppGreen"))
                        Text("Settings")
                            .font(.custom("Bungee-Regular", size: 40))
                            .foregroundStyle(Color("AppYellow"))
                    }
                    .offset(y: 32)
                    .frame(width: getWidth() - 32, alignment: .leading)
                    VStack {
                        List {
                            Section {
                                SettingsTableViewCell(rectColor: "AppOrange", imgName: "person.fill", settingName: "Account")
                                HStack {
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 7)
                                            .foregroundStyle(Color("AppRed"))
                                        Image(systemName: "bell.fill")
                                            .foregroundStyle(.white)
                                    }
                                    .frame(width: 30, height: 30)
                                    Text("Notifications")
                                        .font(.custom("NotoSans-Regular", size: 16))
                                        .offset(x: 8)
                                    Spacer()
                                    Toggle("", isOn: $toggleSwitch)
                                    
                                }
                                .padding(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
                                .frame(width: getWidth() - 32)
                                SettingsTableViewCell(rectColor: "AppLightGreen", imgName: "key.fill", settingName: "Security")
                                SettingsTableViewCell(rectColor: "AppBlue", imgName: "info", settingName: "Help")
                            }
                        header: {
                            Text("Settings")
                                .font(.custom("NotoSans-Medium", size: 14))
                                .foregroundStyle(Color("AppGray"))
                        }
                        }
                        .shadow(radius: 5, y: 4)
                        .scrollContentBackground(.hidden)
                        .frame(height: 300)
                        Spacer()
                        Button(action: {
                            print("Button tapped!")
                            authViewModel.signOut()
                            authViewModel.listenToAuthState()
                        }) {
                            HStack {
                                Image(systemName: "power")
                                    .resizable()
                                    .frame(width:24, height: 24)
                                Text("LogOut")
                            }
                        }
                              .font(.custom("NotoSans-Medium", size: 16))
                              .foregroundColor(Color.white)
                              .frame(width: getWidth() - 32, height: 52)
                              .background(Color("AppRed"))
                              .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                              .offset(y: -48)
                    }
                    .offset(y: 32)
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
