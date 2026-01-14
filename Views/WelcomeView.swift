//
//  WelcomeView.swift
//  Stocks
//
//  Created by Adam Ibragimov on 10.01.26.
//

import SwiftUI

struct WelcomeView: View {
    // Eine Funktion, die wir aufrufen, wenn der Button gedrückt wird
    var onStartTap: () -> Void
    
    // Animationen für das Erscheinen
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            // Hintergrund (Leichter Verlauf)
            LinearGradient(
                colors: [Color.green.opacity(0.1), Color.white],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                // Das LOGO "StockS"
                HStack(spacing: 2) {
                    Text("Stock")
                        .font(.system(size: 50, weight: .bold))
                        .foregroundStyle(.primary) // Schwarz im Lightmode
                    
                    Text("S")
                        .font(.system(size: 50, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(width: 60, height: 60)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(Color.green)
                                .shadow(color: .green.opacity(0.4), radius: 10, x: 0, y: 5)
                        )
                }
                .scaleEffect(isAnimating ? 1.0 : 0.8)
                .opacity(isAnimating ? 1 : 0)
                
                // Untertitel & Grafik
                VStack(spacing: 16) {
                    Image(systemName: "chart.xyaxis.line")
                        .font(.system(size: 80))
                        .foregroundStyle(.green)
                        .padding(.bottom, 20)
                        .symbolEffect(.bounce, value: isAnimating)
                    
                    Text("Deine Finanzen im Blick")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Text("Verfolge Aktienkurse in Echtzeit,\nerstelle deine Watchlist und bleib informiert.")
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 32)
                }
                .opacity(isAnimating ? 1 : 0)
                .offset(y: isAnimating ? 0 : 20)
                
                Spacer()
                
                // Start-Button
                Button {
                    // Aktion: Wir sagen der App "Es geht los!"
                    withAnimation {
                        onStartTap()
                    }
                } label: {
                    Text("Login")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(Color.green)
                        .clipShape(Capsule())
                        .shadow(color: .green.opacity(0.3), radius: 10, x: 0, y: 5)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 50)
                .opacity(isAnimating ? 1 : 0)
                .offset(y: isAnimating ? 0 : 20)
                
            }
        }
        .onAppear {
            // Startet die Animationen, sobald die View sichtbar wird
            withAnimation(.easeOut(duration: 0.8)) {
                isAnimating = true
            }
        }
    }
}

#Preview {
    WelcomeView(onStartTap: {})
}
