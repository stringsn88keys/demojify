# frozen_string_literal: true

require "spec_helper"

RSpec.describe Demojify::Converter do
  describe ".convert" do
    it "converts simple emoji to text" do
      text = "Hello 😀 World"
      result = Demojify::Converter.convert(text)
      expect(result).to eq("Hello [grinning] World")
    end
    
    it "converts multiple emoji" do
      text = "😀 👍 ❤️"
      result = Demojify::Converter.convert(text)
      expect(result).to include("[grinning]")
      expect(result).to include("[+1]")
      expect(result).to include("[heart]")
    end
    
    it "leaves non-emoji text unchanged" do
      text = "Hello World"
      result = Demojify::Converter.convert(text)
      expect(result).to eq("Hello World")
    end
    
    it "handles empty strings" do
      text = ""
      result = Demojify::Converter.convert(text)
      expect(result).to eq("")
    end
    
    it "converts emoji in code context" do
      text = "# Comment with emoji 🚀\ncode_here()"
      result = Demojify::Converter.convert(text)
      expect(result).to include("[rocket]")
      expect(result).to include("code_here()")
    end
  end
end
