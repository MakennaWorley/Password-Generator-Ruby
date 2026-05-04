def ask_yes_no(question)
  loop do
    print "#{question} (y/n): "
    input = gets.chomp.downcase
    return true if input == "y"
    return false if input == "n"
    puts "Please enter y or n."
  end
end

def get_length
  loop do
    print "Password length: "
    input = gets.chomp
    return input.to_i if input.to_i > 0
    puts "Enter a valid number > 0."
  end
end

def generate_password(length, options)
  chars = []

  chars += ('a'..'z').to_a if options[:lowercase]
  chars += ('A'..'Z').to_a if options[:uppercase]
  chars += ('0'..'9').to_a if options[:numbers]
  chars += %w[! @ # $ % ^ & * ( ) _ + - = { } [ ] | : ; < > , . ? /] if options[:symbols]

  raise "No character sets selected!" if chars.empty?

  password = []
  length.times do
    password << chars.sample
  end

  password.join
end

puts "=== Ruby CLI Password Generator ==="

length = get_length

options = {
  lowercase: true, # always include lowercase
  uppercase: ask_yes_no("Include uppercase letters?"),
  numbers:   ask_yes_no("Include numbers?"),
  symbols:   ask_yes_no("Include symbols?")
}

print "How many passwords to generate? "
count = gets.chomp.to_i
count = 1 if count <= 0

puts "\nGenerated Passwords:\n\n"

count.times do |i|
  pw = generate_password(length, options)
  puts "#{i+1}. #{pw}"
end
