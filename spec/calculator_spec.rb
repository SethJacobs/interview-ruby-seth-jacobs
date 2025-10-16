# frozen_string_literal: true

require_relative "../lib/calculator"

RSpec.describe Calculator do
  subject(:calculator) { described_class.new }

  describe "#add" do
    it "adds two numbers correctly" do
      expect(calculator.add(2, 3)).to eq(5)
    end
  end

  describe "#subtract" do
    it "subtracts two numbers correctly" do
      expect(calculator.subtract(5, 3)).to eq(2)
    end
  end

  describe "#multiply" do
    it "multiplies two numbers correctly" do
      expect(calculator.multiply(4, 3)).to eq(12)
    end
  end

  describe "#divide" do
    it "divides two numbers correctly" do
      expect(calculator.divide(10, 2)).to eq(5)
    end

    it "raises error when dividing by zero" do
      expect { calculator.divide(10, 0) }.to raise_error(ArgumentError, "Cannot divide by zero")
    end
  end
end
