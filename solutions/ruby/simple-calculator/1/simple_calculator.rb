class SimpleCalculator
  ALLOWED_OPERATIONS = ['+', '/', '*'].freeze

  # Custom error class for Task 2
  class UnsupportedOperation < StandardError; end

  def self.calculate(first_operand, second_operand, operation)
    # Task 3: Check for invalid argument types
    unless first_operand.is_a?(Integer) && second_operand.is_a?(Integer)
      raise ArgumentError.new("Arguments must be integers")
    end

    # Task 2: Check for unknown operations
    unless ALLOWED_OPERATIONS.include?(operation)
      raise UnsupportedOperation.new("Operation not supported")
    end

    begin
      # Task 1: Perform the calculation
      result = case operation
               when '+' then first_operand + second_operand
               when '*' then first_operand * second_operand
               when '/' then first_operand / second_operand
               end
      
      # Return the formatted string
      "#{first_operand} #{operation} #{second_operand} = #{result}"

    rescue ZeroDivisionError
      # Task 4: Handle division by zero
      "Division by zero is not allowed."
    end
  end
end