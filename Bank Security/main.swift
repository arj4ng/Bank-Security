// Bank Security Software v0.1
//  main.swift
//
//
//  Created by Arjang Khademi on 26.11.25.
//
// [ SYN₸AX ]
/*
  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗
 ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝
 ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗
 ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║
 ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝
 ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝
*/

import Foundation

// MARK: ╒═══════════[ Bank Security ]═══════════╕
// MARK: │              main.swift               │
// MARK: ╘═══════════════════════════════════════╛

// MARK: ╔═════════════════════════════════════════════════════════════════════════════════════════════╗
// MARK: ║ 3.1 Als Kunde möchte ich meinen Kontostand sehen und Änderungen daran nachvollziehen können ║
// MARK: ╚═════════════════════════════════════════════════════════════════════════════════════════════╝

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
print()


// MARK: ╔═════════════════════════════════════════════════════════════════════════════════╗
// MARK: ║ 3.2 Als Bank möchte ich Beträge in unterschiedliche Datentypen umwandeln können ║
// MARK: ╚═════════════════════════════════════════════════════════════════════════════════╝

let amountInt: Int = 500 // Grundbetrag als Int

let amountDouble: Double = Double(amountInt) // in Double umwandeln

let balanceInCents: Int = Int(accountBalance * 100) // Euro -> Cent

let accountNumberString: String = String(accountNumber) // Kontonummer als String
print()


// MARK: ╔════════════════════════════════════════════════════════════════╗
// MARK: ║ 3.3 Als Bank möchte ich die Daten des Kunden gruppieren können ║
// MARK: ╚════════════════════════════════════════════════════════════════╝

var customerAccount = (accountNumber, accountBalance, userName) // (KontoNr, Kontostand, Name)

// Werte aus dem Tuple ausgeben
print(customerAccount.0) // Kontonummer
print(customerAccount.1) // Kontostand
print(customerAccount.2) // Kontoinhaber

// MARK: Kontostand im Tuple ändern
customerAccount.1 = 999.99 // neuen Kontostand setzen

// aktualisierte Daten ausgeben
print(customerAccount.0) // Kontonummer
print(customerAccount.1) // neuer Kontostand
print(customerAccount.2) // Kontoinhaber
print()


// MARK: ╔═════════════════════════════════════════════════════════════════════════════════════╗
// MARK: ║ 3.4 Als Bank möchte ich den Kontostand des Kunden ändern können (Gebühren & Zinsen) ║
// MARK: ╚═════════════════════════════════════════════════════════════════════════════════════╝

accountBalance -= 5 // 5€ Kontoführungsgebühr abziehen
print("Kontostand nach Gebühr: \(accountBalance) €") // Output

let interestRate = 0.05 // 5% Zinsen

let interestAmount = accountBalance * interestRate // Zinsen berechnen

accountBalance += interestAmount // Zinsen aufs Konto addieren
print("Kontostand nach Zinsen: \(accountBalance) €") // Output
print()


// MARK: ╔══════════════════════════════════════════════════════════════════════════════════════════╗
// MARK: ║ 3.5 Als Kunde möchte ich sehen können, wie viel Prozent des Kreditrahmens genutzt wurden ║
// MARK: ╚══════════════════════════════════════════════════════════════════════════════════════════╝

let creditLimit: Int = 1000 // Kreditlimit
let usedAmount: Double = 123.45 // aktuell belasteter Betrag

let usagePercentage = (usedAmount / Double(creditLimit)) * 100 // Berechnung in Prozent

print("Kreditrahmen genutzt: \(String(format: "%.2f", usagePercentage)) %")



// MARK: ╔════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
// MARK: ║ 3.6 Als Kunde möchte ich sehen können, wie viel Geld ich langfristig, mittelfristig und kurzfristig anlegen möchte ║
// MARK: ╚════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╝

// Prozent für die drei Konten
let longTermRate = 0.50    // 50% für langfristiges Sparen
let midTermRate = 0.30     // 30% für mittelfristige Ausgaben
let shortTermRate = 0.20   // 20% für kurzfristige Ausgaben

// Berechnungen auf Basis des aktuellen Kontostands
let longTermAmount = accountBalance * longTermRate
let midTermAmount = accountBalance * midTermRate
let shortTermAmount = accountBalance * shortTermRate

// Ausgabe, gerundet auf zwei Nachkommastellen
print("Langfristiges Sparen: \(String(format: "%.2f", longTermAmount)) €")
print("Mittelfristige Ausgaben: \(String(format: "%.2f", midTermAmount)) €")
print("Kurzfristige Ausgaben: \(String(format: "%.2f", shortTermAmount)) €")
