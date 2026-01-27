class Acronym
  def self.abbreviate(phrase)
    # 1. Clean up hyphens and underscores (important for the 'metal-oxide' test!)
    # We use .gsub to turn punctuation into spaces so .split works perfectly.
    clean_phrase = phrase.gsub("-", " ").gsub("_", " ")
    
    # 2. Split into an array of words
    words = clean_phrase.split(" ")
    
    acronym = ""
    
    # 3. Iterate and grab the first letter of each word
    words.each do |word|
      # word[0] gets the first character
      # .upcase makes sure it's capital
      acronym += word[0].upcase
    end
    
    # 4. Return the final string
    acronym
  end
end