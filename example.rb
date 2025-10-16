#!/usr/bin/env ruby
# frozen_string_literal: true

# Example script demonstrating how to use the Calculator class
require_relative "lib/calculator"

calculator = Calculator.new

puts "Calculator Demo:"
puts "==============="
puts "Addition: 5 + 3 = #{calculator.add(5, 3)}"
puts "Subtraction: 5 - 3 = #{calculator.subtract(5, 3)}"
puts "Multiplication: 5 * 3 = #{calculator.multiply(5, 3)}"
puts "Division: 15 / 3 = #{calculator.divide(15, 3)}"

begin
  puts "Division by zero: 5 / 0 = #{calculator.divide(5, 0)}"
rescue ArgumentError => e
  puts "Error caught: #{e.message}"
end
