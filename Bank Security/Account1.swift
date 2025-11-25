//
//  Account1.swift
//  Bank Security
//
//  Created by Arjang Khademi on 25.11.25.
//

import Foundation


// Bank Security Software v0.1



// Als Nutzer der "Bank Security Software" möchte ich meine Nutzerdaten speichern können.
// Als Bank möchte ich sicherstellen, dass Daten, die sich nicht verändern, auch nicht verändert werden können.

// USER DATA
// Data (never change → let)
let userName: String = "Beate Beispiel" // <-- Name
let userAge: Int = 39 // <-- Alter
let isAdult: Bool = true // <-- Erwachsen
let city: String = "Berlin" // <-- Stadt
let streetName: String = "Breite Straße" // <-- Straße
let houseNumber: Int = 123 // <-- Hausnummer
let email: String = "beate.beispiel@example.com" // <-- E-Mail
let phoneNumber: String = "+49123456789" // <-- Telefonnummer



// Als Bank möchte ich die Kontodaten korrekt abspeichern können.

// ACCOUNT DATA (Bank Security Software)
// NOT CHANGABLE → let
let bankName: String = "Beispielbank Deutschland" // <-- Bank
let bankCity: String = "Berlin" // <-- Standort Bank (Stadt)
let accountNumber: Int = 12345678 // <-- Kontonummer
let iban: String = "DE1234567891011213" // <-- IBAN
let pin: Int = 1234 // <-- Pin
// CHANGABLE → var
var isAccountLocked: Bool = false // <-- Konto gesperrt
var accountBalance: Double = 1530.40 // <-- Kontostand



// Als Bank möchte ich Metadaten wie Bonität oder die NutzerID korrekt abspeichern können.

// META DATA
// Int = 64bit (19 numbers) / ID of User = 20 numbers / UUID better option
let userId: UUID = UUID() // <-- Nutzer-ID
var creditScore: Int = 750 // <-- Bonität
var lastWithdrawal: Double = -100.00 // <-- Höhe der letzten Abbuchung

