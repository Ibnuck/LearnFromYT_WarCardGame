//
//  ContentView.swift
//  War Card Game
//
//  Created by Ibnu Taufick Ahraza on 08/04/26.
//

import SwiftUI

struct ContentView: View {
    
    @State var playerCard = "back"
    @State var cpuCard = "back"
    @State var playerScore = 0
    @State var cpuScore = 0
    
    var body: some View {
        ZStack {
            Image("background-plain")
            VStack {
                Spacer()
                //logo
                Image("logo")
                Spacer()
                //card
                HStack {
                    Spacer()
                    Image(playerCard)
                    Spacer()
                    Image(cpuCard)
                    Spacer()
                }
                Spacer()
                //button
                Button {
                    dealCards()
                } label: {
                    Image("button")
                }
                Spacer()
                //score
                HStack {
                    Spacer()
                    VStack {
                        Text("Player")
                            .font(.headline)
                            .padding(.bottom, 10)
                        Text(String(playerScore))
                            .font(.largeTitle)
                    }
                    Spacer()
                    VStack {
                        Text("CPU")
                            .font(.headline)
                            .padding(.bottom, 10)
                        Text(String(cpuScore))
                            .font(.largeTitle)
                        
                    }
                    Spacer()
                }
                .foregroundStyle(Color.white)
                Spacer()
            }
        }
        .padding()
    }
    
    func dealCards() {
        //Randomize card values
        var playerValue = Int.random(in: 2...14)
        var cpuValue = Int.random(in: 2...14)
        
        //Update the card images
        playerCard = "card" + String(playerValue)
        cpuCard = "card" + String(cpuValue)
        
        // Calculate the score
        if playerValue > cpuValue {
            // Action taken if true
            playerScore += 1
        }
        else if cpuValue > playerValue {
            cpuScore += 1
        }
        else {
            playerValue += 0
            cpuValue += 0
        }
        
        // Update the score labels
    }
    
}

#Preview {
    ContentView()
}
