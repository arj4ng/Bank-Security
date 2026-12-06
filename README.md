<div align="center">

# 🏦 Bank Security

### Swift Banking Simulation & Data Processing

A native macOS command-line application exploring financial calculations,
data representation, reversible text transformations and string processing
using Swift.

<br>

![Swift](https://img.shields.io/badge/Swift-FA7343?style=for-the-badge&logo=swift&logoColor=white)
![macOS](https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=apple&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-147EFB?style=for-the-badge&logo=xcode&logoColor=white)
![Foundation](https://img.shields.io/badge/Foundation-142D4E?style=for-the-badge)

![Version](https://img.shields.io/badge/Version-0.1-C9A227?style=flat-square)
![Interface](https://img.shields.io/badge/Interface-Command_Line-142D4E?style=flat-square)
![macOS](https://img.shields.io/badge/macOS-14.5+-000000?style=flat-square)
![Dependencies](https://img.shields.io/badge/External_Dependencies-None-2EA44F?style=flat-square)

<br>

[Overview](#overview) ·
[Features](#features) ·
[Program Flow](#program-flow) ·
[Swift Concepts](#swift-concepts) ·
[Getting Started](#getting-started)

</div>

---

## Overview

**Bank Security** is a Swift command-line project developed in
November 2025 during the mobile application development program
at Syntax Institut.

The project uses a fictional banking scenario to explore fundamental
programming concepts, including typed variables, financial arithmetic,
data grouping, string interpolation, dictionaries, character
substitution and basic validation.

It represents an early milestone in my Swift development journey,
establishing the programming foundations required for more advanced
native Apple applications.

## Features

<table>
<tr>
<td width="50%" valign="top">

### 💳 Account Management

- Fictional customer and account data
- Deposit and withdrawal calculations
- Mutable account balance
- UUID-based customer identification
- Banknote remainder calculation

</td>
<td width="50%" valign="top">

### 📊 Financial Calculations

- Account maintenance fees
- Interest calculation
- Credit limit utilization
- Percentage-based savings allocation
- Currency value conversion

</td>
</tr>
<tr>
<td width="50%" valign="top">

### 🔐 Text Transformation

- Reversible emoji substitution
- Uppercase and lowercase mappings
- Transfer message reconstruction
- Unicode string processing

</td>
<td width="50%" valign="top">

### 🛡️ Message Inspection

- Empty string checks
- Character counting
- Required keyword checks
- Prefix and suffix extraction

</td>
</tr>
<tr>
<td width="50%" valign="top">

### 📡 Morse Code Encoding

- Character-to-code dictionary
- Alphabet and numeric mappings
- Character iteration
- Optional dictionary lookup
- Word separation

</td>
<td width="50%" valign="top">

### 🧱 Data Representation

- Explicit Swift data types
- Constants and variables
- Tuple-based data grouping
- Multiline string literals
- Numeric type conversion

</td>
</tr>
</table>

## Program Flow

The application executes a sequence of predefined banking
and text-processing demonstrations.

```mermaid
flowchart TD
    A["Initialize Sample Account"]
    B["Account Balance Operations"]
    C["Numeric Type Conversion"]
    D["Customer Data Grouping"]
    E["Fees and Interest"]
    F["Credit Limit Calculation"]
    G["Savings Allocation"]
    H["Transfer Message"]
    I["Emoji Substitution"]
    J["Reverse Substitution"]
    K["Message Inspection"]
    L["String Extraction"]
    M["Morse Code Encoding"]
    N["Console Output"]

    A --> B --> C --> D --> E --> F --> G
    G --> H --> I --> J --> K --> L --> M --> N
```

## Financial Simulation

The application demonstrates basic financial arithmetic
using predefined sample values.

| Operation | Sample Value |
|---|---:|
| Initial account balance | EUR 1,530.40 |
| Deposit | EUR 250.00 |
| Withdrawal | EUR 120.00 |
| Account maintenance fee | EUR 5.00 |
| Interest rate | 5% |
| Credit limit | EUR 1,000.00 |
| Used credit | EUR 123.45 |
| Credit utilization | 12.35% |

### Savings Allocation

The resulting account balance is distributed across three
illustrative financial categories.

```mermaid
pie showData
    title Savings Allocation
    "Long-term savings" : 50
    "Medium-term expenses" : 30
    "Short-term expenses" : 20
```

These calculations demonstrate arithmetic operators, numeric
conversion and percentage-based data processing.

## Reversible Text Transformation

The application constructs a multiline transfer message using
string interpolation and replaces vowels with predefined Unicode
emoji characters.

```mermaid
flowchart LR
    A["Original Message"]
    B["Emoji Substitution"]
    C["Transformed Message"]
    D["Reverse Substitution"]
    E["Restored Message"]

    A --> B --> C --> D --> E
```

### Example Substitution Mapping

| Character | Replacement |
|:---:|:---:|
| a | 🕵️ |
| e | 👻 |
| i | 🤖 |
| o | 🐫 |
| u | 🎯 |
| A | 🧩 |
| E | ✨ |
| I | 🔥 |
| O | 🌑 |
| U | 💫 |

This implementation demonstrates reversible string manipulation.
It is an educational substitution technique, not cryptographic
encryption.

## Message Inspection

After reversing the substitution, the program inspects the
reconstructed transfer message.

| Check | Swift Operation |
|---|---|
| Empty message | `isEmpty` |
| Message length | `count` |
| Required keywords | `contains()` |
| First ten characters | `prefix(10)` |
| Last ten characters | `suffix(10)` |

The application reports the presence of the expected banking
keywords and displays the message length.

These checks demonstrate basic string inspection rather than
complete financial transaction validation.

## Morse Code Encoding

A Swift dictionary maps supported letters and numbers to
their corresponding Morse code representations.

```mermaid
flowchart LR
    A["Input String"]
    B["Uppercase Conversion"]
    C["Character Iteration"]
    D["Dictionary Lookup"]
    E["Morse Code Output"]

    A --> B --> C --> D --> E
```

Example:

```text
Input:   SWIFT
Output:  ... .-- .. ..-. -
```

Supported characters include A-Z and 0-9.
Spaces are represented as word separators, while unsupported
characters are omitted.

## Swift Concepts

| Concept | Application |
|---|---|
| Constants and variables | Immutable and mutable account data |
| String | Customer information and transfer messages |
| Int | Account numbers and integer calculations |
| Double | Balances, interest and percentages |
| Bool | Account status and inspection results |
| UUID | Sample customer identification |
| Tuples | Grouping related account values |
| Dictionaries | Morse code character mapping |
| Type conversion | Int, Double and String conversion |
| Arithmetic operators | Financial calculations |
| Modulo operator | Banknote remainder calculation |
| String interpolation | Formatted console messages |
| Multiline strings | Transfer message construction |
| Unicode processing | Emoji substitution |
| Optional binding | Safe dictionary value lookup |
| For-in loops | Character-by-character processing |
| Conditional statements | Morse code character handling |
| Ternary operator | Formatted inspection results |
| Foundation formatting | Decimal output formatting |

## Technology Stack

| Technology | Purpose |
|---|---|
| Swift | Core programming language |
| Foundation | UUID, formatting and string utilities |
| Xcode | Development and build environment |
| macOS | Native execution platform |
| Git | Incremental development history |

### Build Configuration

| Property | Value |
|---|---|
| Platform | macOS |
| Deployment target | macOS 14.5 |
| Swift language mode | Swift 5 |
| Application version | 0.1 |
| Interface | Command line |
| External dependencies | None |

## Project Structure

```text
Bank-Security/
│
├── Bank Security/
│   ├── Account1.swift
│   └── main.swift
│
├── Bank Security.xcodeproj/
│   └── project.pbxproj
│
├── .gitignore
└── README.md
```

### Source Responsibilities

| File | Responsibility |
|---|---|
| `Account1.swift` | Sample account data, transfer message construction and emoji substitution |
| `main.swift` | Financial calculations, reverse substitution, message inspection and Morse code encoding |

## Getting Started

### Requirements

- macOS 14.5 or newer
- Xcode with a compatible Swift toolchain

### Installation

```bash
git clone https://github.com/arj4ng/Bank-Security.git
cd Bank-Security
open "Bank Security.xcodeproj"
```

Select the project scheme in Xcode and press `Cmd + R`
to build and execute the application.

The demonstration results appear in the Xcode debug console.

### Terminal Execution

The project can also be compiled directly using the Swift compiler:

```bash
swiftc "Bank Security/Account1.swift" \
       "Bank Security/main.swift" \
       -o BankSecurity

./BankSecurity
```

## Development Journey

This project represents an early stage of my Swift development
education.

Its primary focus is understanding the language itself before
progressing to graphical interfaces, object-oriented design,
application architecture and native iOS development.

The original Git history is preserved to document the incremental
completion of the programming exercises.

## Project Scope

Bank Security is an educational programming exercise using
fictional sample data.

It is not a production banking application and does not provide
real financial transactions, authentication, cryptographic
security, persistent account storage or network communication.

The program runs predefined demonstrations rather than accepting
interactive customer input.

### Potential Improvements

- Structured account models using Swift structs
- Dedicated functions for financial operations
- Decimal-based monetary calculations
- Interactive command-line input
- Stronger transaction validation
- Automated unit tests
- Separation of business logic and presentation
- Standard cryptographic APIs for genuine security requirements

---

<div align="center">

### Arjang Khademi

Software Developer · UI/UX Design · Creative Technology

Developed in November 2025 during the mobile application
development program at Syntax Institut.

[![GitHub](https://img.shields.io/badge/GitHub-arj4ng-181717?style=for-the-badge&logo=github)](https://github.com/arj4ng)

</div>
