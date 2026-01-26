module Port
  IDENTIFIER = :PALE
  
  def self.get_identifier(city)
    city.upcase[0..3].to_sym # Note: [0..3] gives 4 letters, [0..2] gives 3.
  end

  def self.get_terminal(ship_identifier)
    # 1. Convert symbol to string so we can inspect the characters
    # 2. Check if it starts with "OIL" or "GAS"
    
    ship_str = ship_identifier.to_s

    if ship_str.start_with?("OIL") || ship_str.start_with?("GAS")
      :A
    else
      :B
    end
  end
end
