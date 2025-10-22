# frozen_string_literal: true

require "gemoji"

module Demojify
  # Converts emoji to ASCII-friendly text representations
  class Converter
    # Convert all emoji in text to [alt text] format
    # @param text [String] the text to convert
    # @return [String] text with emoji replaced by [alt text]
    def self.convert(text)
      result = text.dup
      
      # Get all emoji from gemoji library, sorted by length (longest first)
      # This ensures we match longer emoji sequences before shorter ones
      emoji_list = Emoji.all.sort_by { |e| -e.unicode_aliases.map(&:length).max }
      
      emoji_list.each do |emoji|
        # Try each unicode representation of the emoji
        emoji.unicode_aliases.each do |unicode_char|
          # Replace emoji with [name] format
          result.gsub!(unicode_char, "[#{emoji.name}]")
        end
      end
      
      result
    end
  end
end
