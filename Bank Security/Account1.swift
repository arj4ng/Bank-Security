//
//  Account1.swift
//  Bank Security
//
//  Created by Arjang Khademi on 25.11.25.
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


// MARK: ╔═══════════[ Bank Security ]═══════════╗
// MARK: ║              Account 01               ║
// MARK: ╚═══════════════════════════════════════╝
// NOTE: Ich speichere hier meine Nutzerdaten


// MARK: ╔══════════════════════╗
// MARK: ║ --- Nutzer Daten --- ║
// MARK: ╚══════════════════════╝

// Data (never change → let)
let userName: String = "Beate Beispiel" // Name
let userAge: Int = 39 // Alter
let isAdult: Bool = true // volljährig
let city: String = "Berlin" // Stadt
let streetName: String = "Breite Straße" // Straße
let houseNumber: Int = 123 // Hausnr.
let email: String = "beate.beispiel@example.com" // Mail
let phoneNumber: String = "+49123456789" // Tel



// MARK: ╔═════════════════════╗
// MARK: ║ --- Konto Daten --- ║
// MARK: ╚═════════════════════╝

// Bleibt gleich → let
let bankName: String = "Beispielbank Deutschland" // Bank
let bankCity: String = "Berlin" // Filiale
let accountNumber: Int = 12345678 // Konto-Nr.
let iban: String = "DE1234567891011213" // IBAN
let pin: Int = 1234 // PIN
// Kann sich ändern → var
var isAccountLocked: Bool = false // gesperrt?
var accountBalance: Double = 1530.40 // Guthaben



// MARK: ╔════════════════════╗
// MARK: ║ --- Meta Infos --- ║
// MARK: ╚════════════════════╝
// Zusatzinfos für die Bank
// Int = 64bit (19 numbers) / ID of User = 20 numbers / UUID better option
let userId: UUID = UUID() // User-ID
var creditScore: Int = 750 // Score
var lastWithdrawal: Double = -100.00 // letzte Abbuchung



// MARK: ╔═══════════════════════════╗
// MARK: ║ --- Überweisung Daten --- ║
// MARK: ╚═══════════════════════════╝
// Als Nutzer möchte ich Überweisungen tätigen können

// Grunddaten für die Überweisung
let transferCurrency: String = "€"         // Währung
let transferAmount: Double = 500           // Betrag

// Header der Überweisung (zweizeilig)
let transferHeader: String = "Überweisung\nUnverschlüsselt" // Header-Ausgabe

// Nachricht der Überweisung (mit String-Interpolation)
let transferMessage: String = """
Name: \(userName)

Bank: \(bankName), \(bankCity)
Kontonummer: \(accountNumber)
IBAN: \(iban)

Betrag: \(transferAmount)\(transferCurrency)

Verwendungszweck: Für unsere kommende Islandreise - 
hier ist mein Beitrag zur gemeinsamen Abenteuerkasse, 
damit wir unvergessliche Erlebnisse schaffen können!
"""

// Header + Nachricht kombiniert
let fullTransferOutput: String = "\(transferHeader)\n\n\(transferMessage)"


// MARK: ╔═══════════════════════════════════╗
// MARK: ║ --- Überweisung verschlüsseln --- ║
// MARK: ╚═══════════════════════════════════╝
// Als Kunde möchte ich, dass die Überweisung sicher ausgeführt wird
// Als Bank möchte ich die privaten Daten meiner Kunden schützen

// Originale Überweisungsnachricht holen (aus Account1)
let originalTransfer = fullTransferOutput

// einfache Emoji-Verschlüsselung (leicht rückgängig zu machen)
let encryptedTransfer = originalTransfer
    .replacing("a", with: "🕵️")
    .replacing("e", with: "👻")
    .replacing("i", with: "🤖")
    .replacing("o", with: "🐫")
    .replacing("u", with: "🎯")
    .replacing("A", with: "🧩")
    .replacing("E", with: "✨")
    .replacing("I", with: "🔥")
    .replacing("O", with: "🌑")
    .replacing("U", with: "💫")



