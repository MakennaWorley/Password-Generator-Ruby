# Ruby CLI Password Generator

A simple command-line password generator written in Ruby that creates secure random passwords with customizable options.

## Features

- Customize password length
- Choose character sets: lowercase, uppercase, numbers, and symbols
- Generate multiple passwords at once
- Lowercase letters are always included

## Requirements

- Ruby 2.0 or higher

## How to Run

1. Navigate to the project directory:
   ```bash
   cd "password generator"
   ```

2. Run the script:
   ```bash
   ruby main.rb
   ```

3. Follow the interactive prompts:
   - Enter your desired password length
   - Choose whether to include uppercase letters (y/n)
   - Choose whether to include numbers (y/n)
   - Choose whether to include symbols (y/n)
   - Enter how many passwords you'd like to generate

## Example Usage

```
=== Ruby CLI Password Generator ===
Password length: 16
Include uppercase letters? (y/n): y
Include numbers? (y/n): y
Include symbols? (y/n): y
How many passwords to generate? 3

Generated Passwords:

1. aB3$xQmK9@pL2vW!
2. fR7&nJ5*tY8#sD1-
3. cV4%hG6^zP0+wX2=
```

## Character Sets

- **Lowercase**: a-z (always included)
- **Uppercase**: A-Z (optional)
- **Numbers**: 0-9 (optional)
- **Symbols**: ! @ # $ % ^ & * ( ) _ + - = { } [ ] | : ; < > , . ? /
