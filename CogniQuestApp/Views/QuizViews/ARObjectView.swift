//
//  ARObjectView.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 17/01/24.
//

import SwiftUI

struct ARObjectView: View {
    @State var word: Words
    @State private var url: URL?
    var body: some View {
        NavigationStack {
            Text("")
        }
        
        
    }
}

#Preview {
    ARObjectView(word: Words(word: "CAR", description: "Sample"))
}
