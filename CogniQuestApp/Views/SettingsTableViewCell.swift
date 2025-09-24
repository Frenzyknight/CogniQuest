//
//  SettingsTableViewCell.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 19/01/24.
//

import SwiftUI

struct SettingsTableViewCell: View {
    var rectColor: String
    var imgName: String
    var settingName: String
    
    var body: some View {
        HStack {
            ZStack {
                RoundedRectangle(cornerRadius: 7)
                    .foregroundStyle(Color(rectColor))
                Image(systemName: imgName)
                    .foregroundStyle(.white)
            }
            .frame(width: 30, height: 30)
            Text(settingName)
                .font(.custom("NotoSans-Regular", size: 16))
                .offset(x: 8)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(Color("AppGray").opacity(0.3))
            
        }
        .padding(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
        .frame(width: getWidth() - 32)
    }
}

#Preview {
    SettingsTableViewCell(rectColor: "AppOrange", imgName: "person.fill", settingName: "Account")
}
