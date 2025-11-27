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

// MARK: ╔════════[ Bank Security v0.1 ]════════╗
// MARK: ║              main.swift              ║
// MARK: ╚══════════════════════════════════════╝

// MARK: ╔═════════════════════════════════════════════════════════════════════════════════════════════╗
// MARK: ║ 3.1 Als Kunde möchte ich meinen Kontostand sehen und Änderungen daran nachvollziehen können ║
// MARK: ╚═════════════════════════════════════════════════════════════════════════════════════════════╝
print("\n═══════════════[ 3.1 KONTOVERWALTUNG ]═══════════════\n")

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
print("\n═══════════════[ 3.3 DATEN GRUPPIEREN ]═══════════════\n")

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
print("\n═══════════════[ 3.4 GEBÜHREN & ZINSEN ]═══════════════\n")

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
print("\n═══════════════[ 3.5 KREDITRAHMEN ]═══════════════\n")

let creditLimit: Int = 1000 // Kreditlimit
let usedAmount: Double = 123.45 // aktuell belasteter Betrag

let usagePercentage = (usedAmount / Double(creditLimit)) * 100 // Berechnung in Prozent

print("Kreditrahmen genutzt: \(String(format: "%.2f", usagePercentage)) %")



// MARK: ╔════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
// MARK: ║ 3.6 Als Kunde möchte ich sehen können, wie viel Geld ich langfristig, mittelfristig und kurzfristig anlegen möchte ║
// MARK: ╚════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╝
print("\n═══════════════[ 3.6 GELD AUFTEILEN ]═══════════════\n")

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



// MARK: ╔═══════════════════════════════════════════╗
// MARK: ║ 4.2 Ausgabe der verschlüsselten Nachricht ║
// MARK: ╚═══════════════════════════════════════════╝
print("\n═══════════════[ 4.2 VERSCHLÜSSELUNG ]═══════════════\n")

print("🔐 VERSCHLÜSSELTE ÜBERWEISUNG:")
print(encryptedTransfer)
print()



// MARK: ╔════════════════════════════════════════════════════════════╗
// MARK: ║ 4.3 Als Bank möchte ich die Nachricht entschlüsseln können ║
// MARK: ╚════════════════════════════════════════════════════════════╝
print("\n═══════════════[ 4.3 ENT-SCHLÜSSELUNG ]═══════════════\n")

// verschlüsselte Nachricht aus der Konsole kopiert 
let encryptedCopy = encryptedTransfer

// Rückwärts ersetzen – Emoji wieder zu Buchstaben machen
// Hinweis: Reihenfolge ist wichtig, sonst überschneidet sich etwas
let decryptedTransfer = encryptedCopy
    .replacing("🕵️", with: "a")
    .replacing("👻", with: "e")
    .replacing("🤖", with: "i")
    .replacing("🐫", with: "o")
    .replacing("🎯", with: "u")
    .replacing("🧩", with: "A")
    .replacing("✨", with: "E")
    .replacing("🔥", with: "I")
    .replacing("🌑", with: "O")
    .replacing("💫", with: "U")

print("🔓 ENTSCHLÜSSELT:")
print(decryptedTransfer)
print()


// MARK: ╔═══════════════════════════════════════════════════════════════╗
// MARK: ║ 4.4 Als Bank möchte ich prüfen, ob die Überweisung gültig ist ║
// MARK: ╚═══════════════════════════════════════════════════════════════╝
print("\n═══════════════[ 4.4 VALIDIERUNG DER ÜBERWEISUNG ]═══════════════\n")

// 1. prüfen, ob der entschlüsselte Text leer ist
let isEmpty = decryptedTransfer.isEmpty           // true / false

// 2. prüfen, wie viele Zeichen der Text hat
let characterCount = decryptedTransfer.count     // Anzahl der Zeichen

// 3. wichtige Schlüsselwörter prüfen (stichprobenartig)
let containsName = decryptedTransfer.contains("Name")
let containsBank = decryptedTransfer.contains("Bank")
let containsIBAN = decryptedTransfer.contains("IBAN")
let containsAmount = decryptedTransfer.contains("Betrag")

print("📊 GÜLTIGKEITS-PRÜFUNG DER ÜBERWEISUNG\n")

print("➤ Ist die Nachricht leer?: \(isEmpty ? "JA ❌" : "NEIN ✅")")
print("➤ Anzahl der Zeichen: \(characterCount) (muss < 400 sein)")

print("➤ Enthält 'Name'?: \(containsName ? "JA ✅" : "NEIN ❌")")
print("➤ Enthält 'Bank'?: \(containsBank ? "JA ✅" : "NEIN ❌")")
print("➤ Enthält 'IBAN'?: \(containsIBAN ? "JA ✅" : "NEIN ❌")")
print("➤ Enthält 'Betrag'?: \(containsAmount ? "JA ✅" : "NEIN ❌")")
print()


// MARK: ╔═════════════════════════════════════════════════════════════════╗
// MARK: ║ 4.5 Als Bank möchte ich nur einen Teil der Transaktion ausgeben ║
// MARK: ╚═════════════════════════════════════════════════════════════════╝
print("\n═══════════════[ 4.5 STRING-TEILANSICHT ]═══════════════\n")

// ersten 10 Zeichen aus dem entschlüsselten Text
let firstTen = decryptedTransfer.prefix(10)

// letzten 10 Zeichen aus dem entschlüsselten Text
let lastTen = decryptedTransfer.suffix(10)

print("📌 ERWEITERTE STRING-VERARBEITUNG\n")
print("> Erste 10 Zeichen: \(firstTen)")
print("> Letzte 10 Zeichen: \(lastTen)")
print()


// MARK: ╔══════════════════════════════════════════════════════╗
// MARK: ║ 4.6 Ich möchte Nachrichten als Morsecode verschicken ║
// MARK: ╚══════════════════════════════════════════════════════╝
print("\n═══════════════[ 4.6 MORSECODE ]═══════════════\n")

// Morsecode-Tabelle
let morse: [Character: String] = [
    "A": ".-",    "B": "-...",  "C": "-.-.",  "D": "-..",
    "E": ".",     "F": "..-.",  "G": "--.",   "H": "....",
    "I": "..",    "J": ".---",  "K": "-.-",   "L": ".-..",
    "M": "--",    "N": "-.",    "O": "---",   "P": ".--.",
    "Q": "--.-",  "R": ".-.",   "S": "...",   "T": "-",
    "U": "..-",   "V": "...-",  "W": ".--",   "X": "-..-",
    "Y": "-.--",  "Z": "--..",
    "0": "-----", "1": ".----", "2": "..---", "3": "...--",
    "4": "....-", "5": ".....", "6": "-....", "7": "--...",
    "8": "---..", "9": "----."
]

// Text zum Übersetzen
let morseInput = decryptedTransfer.uppercased()

// Variable für die Ausgabe
var morseOutput = ""

// jeden Buchstaben prüfen und übersetzen
for character in morseInput {
    if let code = morse[character] {
        morseOutput += code + " "   // Morse + Leerzeichen
    } else if character == " " {
        morseOutput += "/ "         // Slash trennt Wörter
    }
}

// Ausgabe
print("📡 MORSECODE:")
print(morseOutput)
print()
