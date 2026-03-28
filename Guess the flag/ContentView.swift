//
//  ContentView.swift
//  Guess the flag
//
//  Created by Алексей Макаров on 28.03.2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var countries = ["UK", "USA", "Bangladesh", "Argentina", "Brazil", "Canada", "Greece", "Russia", "Sweden"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    
    @State private var score = 0
    
    @State private var showingScore = false
    
    @State private var scoreTitle = ""
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.black, .white]) , startPoint: .top, endPoint: .bottom)
                .edgesIgnoringSafeArea(.all) // Чтобы залить весь экран телефона
            VStack(spacing: 30) {
                VStack {
                    Text("Выбери флаг:")
                        .foregroundStyle(.white)
                        .font(.headline)
                    Text(countries[correctAnswer])
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                        .fontWeight(.black)
                }
                ForEach(0..<3) {number in
                    Button(action: {
                        self.flagTapped(number)
                        self.showingScore = true
                    }) {
                        Image(self.countries[number])
                            .renderingMode(.original) // Чтобы флаги было видно
                            .frame(width: 250, height: 130)
                            .clipShape(Capsule())
                            .overlay(Capsule().stroke( Color.black, lineWidth: 1)) // Черная линия вокруг флагов
                            .shadow(color: .black, radius: 2)
                    }
                }
                Text("Общий счет: \(score)")
                    .font(.largeTitle)
                    .fontWeight(.black)
            }
        } .alert(isPresented: $showingScore) {
            Alert(title: Text(scoreTitle),message: Text("Общий счет: \(score)"), dismissButton: .default(Text("продолжить")){
                self.askQuestion()
            })
        }
    }
        func askQuestion() {
            countries.shuffle()
            correctAnswer = Int.random(in: 0...2)
        }
    func flagTapped( _ number: Int) {
        if number == correctAnswer{
            scoreTitle = "Правильный ответ!"
            score += 1
        } else {
            scoreTitle = "Неправильно! Это флаг\(countries[number])"
            score -= 1
        }
    }
}




































#Preview {
    ContentView()
}
