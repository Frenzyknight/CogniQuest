//
//  Words.swift
//  CogniQuestApp
//
//  Created by Gaurav Ganju on 15/05/24.
//

import Foundation

class Words {
    let word: String
    let description: String
    
    init(word: String, description: String) {
        self.word = word
        self.description = description
    }
}
struct WordList {
    let wordList: [Words] = [
        Words(word: "TOY", description: "Something fun to play with, like dolls, cars, or action figures."),
        Words(word: "APPLE", description: "A round fruit that is crunchy and sweet, often red, green, or yellow."),
        Words(word: "CAR", description: "A vehicle with four wheels that people drive to go from one place to another."),
        Words(word: "CAT", description: "A small, furry animal that says 'meow' and loves to purr and chase mice."),
        Words(word: "CHAIR", description: "A piece of furniture that you sit on, usually with four legs and a backrest."),
        Words(word: "CUP", description: "A small container with a handle, used for drinking things like water, milk, or juice."),
        Words(word: "PIE", description: "A yummy dessert made with a crust and filled with fruits like apples or berries."),
        Words(word: "PLANE", description: "A big machine with wings that flies in the sky and takes people to faraway places."),
        Words(word: "POT", description: "A round container used for cooking food on the stove."),
        Words(word: "SHOE", description: "Something you wear on your feet to protect them when you walk or run."),
        Words(word: "SLIDE", description: "A playground equipment where you climb up and slide down for fun."),
        Words(word: "SOFA", description: "A big, comfy seat where several people can sit together, often found in living rooms."),
        Words(word: "TRAIN", description: "A long vehicle that travels on tracks and carries people or goods."),
        Words(word: "TRUCK", description: "A large vehicle used to carry heavy loads or goods from one place to another."),
        Words(word: "TANK", description: "A large container for holding liquids, or a big, strong vehicle used by the military."),
        Words(word: "STAIRS", description: "A set of steps that you use to go up or down between different levels of a building."),
        Words(word: "LEAF", description: "The green part of a plant or tree that makes food from sunlight."),
        Words(word: "JET", description: "A fast airplane that flies high in the sky, often used for traveling quickly."),
        Words(word: "FISH", description: "An animal that lives in water, has gills, and swims with fins."),
        Words(word: "BOAT", description: "A small vessel that floats on water and is used for traveling or fishing."),
        Words(word: "BIKE", description: "A vehicle with two wheels that you pedal to move forward."),
        Words(word: "BAG", description: "A container made of cloth or plastic that you use to carry things."),
        Words(word: "MOON", description: "The big, bright object you see in the night sky that changes shape over time."),
        Words(word: "LOCK", description: "A device that keeps doors or containers closed until you open it with a key."),
        Words(word: "CAKE", description: "A sweet, baked treat often enjoyed on birthdays, made from flour, sugar, and eggs."),
        Words(word: "BIRD", description: "An animal with feathers and wings that can usually fly and often sings."),
        Words(word: "BELL", description: "A metal object that makes a ringing sound when you hit or shake it.")
        ]
    func getWord() -> Words {
        return wordList[Int.random(in: 1..<26)]
    }
}

