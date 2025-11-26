// Bank Security Software v0.1
//  main.swift
//
//
//  Created by Arjang Khademi on 26.11.25.
//



import Foundation


// MARK: Als Kunde möchte ich meinen Kontostand sehen und Änderungen daran nachvollziehen können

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



// MARK: Als Bank möchte ich Beträge in unterschiedliche Datentypen umwandeln können

let amountInt: Int = 500 // Grundbetrag als Int

let amountDouble: Double = Double(amountInt) // in Double umwandeln

let balanceInCents: Int = Int(accountBalance * 100) // Euro -> Cent

let accountNumberString: String = String(accountNumber) // Kontonummer als String



// MARK: Als Bank möchte ich die Daten des Kunden gruppieren können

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


// MARK: Als Bank möchte ich den Kontostand des Kunden ändern können (Gebühren & Zinsen)

accountBalance -= 5 // 5€ Kontoführungsgebühr abziehen
print("Kontostand nach Gebühr: \(accountBalance) €")

let interestRate = 0.05 // 5% Zinsen

let interestAmount = accountBalance * interestRate // Zinsen berechnen

accountBalance += interestAmount // Zinsen aufs Konto addieren
print("Kontostand nach Zinsen: \(accountBalance) €")



// MARK: Als Kunde möchte ich sehen können, wie viel Prozent des Kreditrahmens genutzt wurden

let creditLimit: Int = 1000 // Kreditlimit
let usedAmount: Double = 123.45 // aktuell belasteter Betrag

let usagePercentage = (usedAmount / Double(creditLimit)) * 100 // Berechnung in Prozent

print("Kreditrahmen genutzt: \(String(format: "%.2f", usagePercentage)) %")



// MARK: Als Kunde möchte ich sehen können, wie viel Prozent des Kreditrahmens genutzt wurden

// Eingabe vom Benutzer: neuer belasteter Betrag
print("Bitte gib den aktuell belasteten Betrag ein:")

let userInput = readLine()!              // Text aus der Konsole einlesen
let userUsedAmount = Double(userInput)!  // String -> Double umwandeln

let userUsagePercentage = (userUsedAmount / Double(creditLimit)) * 100

print("Kreditrahmen genutzt: \(String(format: "%.2f", userUsagePercentage)) %")
