// Bank Security Software v0.1
//  main.swift
//
//
//  Created by Arjang Khademi on 26.11.25.
//



import Foundation


// Bank Security Software v0.1
//  main.swift
//
//
//  Created by Arjang Khademi on 26.11.25.
//



import Foundation


// --- Kunde: Kontostand & Aktionen ---

print("Aktueller Kontostand: \(accountBalance) €") // Start Kontostand anzeigen

accountBalance += 250 // Einzahlung von 250€
print("Kontostand nach Einzahlung: \(accountBalance) €") // neuer Kontostand nach Einzahlung

accountBalance -= 120 // Abhebung von 120€
print("Kontostand nach Abhebung: \(accountBalance) €") // neuer Kontostand nach Abhebung

let halfBalance = accountBalance / 2 // halben Kontostand ausrechnen
print("Hälfte des Guthabens: \(halfBalance) €") // Ausgabe vom halben Kontostand

let withdrawal = 55 // Kunde will 55€ abheben
let remainder = withdrawal % 10 // Rest, weil nur 10€ Scheine gehen
print("Nicht auszahlbarer Restbetrag: \(remainder) €") // Restbetrag ausgeben

// --- Bank: Umrechnungen & Typen ---

let amountInt: Int = 500 // Grundbetrag als Int

let amountDouble: Double = Double(amountInt) // in Double umwandeln

let balanceInCents: Int = Int(accountBalance * 100) // Euro -> Cent

let accountNumberString: String = String(accountNumber) // Kontonummer als String
