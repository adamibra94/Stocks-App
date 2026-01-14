//
//  StocksApp.swift
//  Stocks
//
//  Created by Adam Ibragimov on 06.01.26.
//

import SwiftUI

@main
struct StocksApp: App {
    // Dieser Zustand merkt sich, ob wir noch im "Welcome"-Modus sind
    @State private var showWelcomeScreen = true
    
    var body: some Scene {
        WindowGroup {
            if showWelcomeScreen {
                // Zuerst der Welcome Screen
                WelcomeView {
                    // Wenn der Button gedrückt wird, wird es auf false gesetzt
                    // Dadurch wechselt SwiftUI automatisch zur ContentView
                    withAnimation {
                        showWelcomeScreen = false
                    }
                }
            } else {
                // Danach kommt die eigentliche App
                ContentView()
                    .transition(.opacity)
            }
        }
    }
}


/*
 import SwiftUI

 @main
 struct StocksApp: App {
     // @AppStorage speichert diesen Wert dauerhaft auf dem Handy
     @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
     
     var body: some Scene {
         WindowGroup {
             if hasSeenOnboarding {
                 // Wenn der Nutzer schon mal da war -> Sofort zur App
                 ContentView()
             } else {
                 // Wenn es das erste Mal ist -> WelcomeView
                 WelcomeView {
                     withAnimation {
                         hasSeenOnboarding = true
                     }
                 }
             }
         }
     }
 }
 */
