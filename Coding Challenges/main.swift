//
//  main.swift
//  Coding Challenges
//
//  Created by Arjang Khademi on 25.11.25.
//


// Als Bank möchte ich Metadaten wie Bonität oder die NutzerID korrekt abspeichern können.

import Foundation

print("Hello, World!")

// Example 1: separator ändern
print("Hallo", "Welt", separator: "...")

// Example 2: terminator ändern
print("Hallo", terminator: " ")
print("Welt")



// Erstelle ein Programm, das ein bestimmtes Datum in Swift speichert und formatiert. (Von ChatGPT generiert. Ich verstehe die Logik, aber würde selbst nicht so darauf kommen.)

import Foundation

// Account balance in EUR
let balanceEUR: Double = 1530.40

// Exchange rates
let rateUSD: Double = 1.12
let rateGBP: Double = 0.85
let rateJPY: Double = 133.15

// Converted values
let balanceUSD = balanceEUR * rateUSD
let balanceGBP = balanceEUR * rateGBP
let balanceJPY = balanceEUR * rateJPY

// Print results with 2 decimal places
print(String(format: "Kontostand in EUR: %.2f €", balanceEUR))
print(String(format: "Kontostand in USD: %.2f $", balanceUSD))
print(String(format: "Kontostand in GBP: %.2f £", balanceGBP))
print(String(format: "Kontostand in JPY: %.2f ¥", balanceJPY))



// === DATE CHALLENGE === (Von ChatGPT generiert. Ich verstehe die Logik, aber würde selbst nicht so darauf kommen.)

// Aufgabe 1: Variablen für Tag, Monat, Jahr
let day: Int = 1
let month: Int = 1
let year: Int = 2000

// Aufgabe 2: DateComponents erstellen
var components = DateComponents()
components.day = day
components.month = month
components.year = year

// Aufgabe 3: Ein Datum generieren
let calendar = Calendar.current
if let date = calendar.date(from: components) {

// Aufgabe 4: Datum formatieren
let formatter = DateFormatter()
formatter.dateFormat = "dd.MM.yyyy"

let formattedDate = formatter.string(from: date)
print("Das Datum ist: \(formattedDate)")
}
