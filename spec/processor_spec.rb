# frozen_string_literal: true

require "spec_helper"
require "tmpdir"
require "fileutils"

RSpec.describe Demojify::Processor do
  let(:test_dir) { Dir.mktmpdir }
  
  after do
    FileUtils.remove_entry(test_dir) if File.exist?(test_dir)
  end
  
  describe "#process!" do
    it "processes ruby files with emoji" do
      # Create test file with emoji
      test_file = File.join(test_dir, "test.rb")
      File.write(test_file, "# Comment 😀\nputs 'hello'")
      
      processor = Demojify::Processor.new(root_dir: test_dir, dry_run: false)
      result = processor.process!
      
      expect(result[:total]).to eq(1)
      expect(result[:changed]).to eq(1)
      
      # Verify file was updated
      content = File.read(test_file)
      expect(content).to include("[grinning]")
      expect(content).not_to include("😀")
    end
    
    it "skips files without emoji" do
      # Create test file without emoji
      test_file = File.join(test_dir, "test.rb")
      File.write(test_file, "# Comment\nputs 'hello'")
      
      processor = Demojify::Processor.new(root_dir: test_dir, dry_run: false)
      result = processor.process!
      
      expect(result[:total]).to eq(1)
      expect(result[:changed]).to eq(0)
      
      # Verify file unchanged
      content = File.read(test_file)
      expect(content).to eq("# Comment\nputs 'hello'")
    end
    
    it "respects dry run mode" do
      # Create test file with emoji
      test_file = File.join(test_dir, "test.rb")
      original_content = "# Comment 😀\nputs 'hello'"
      File.write(test_file, original_content)
      
      processor = Demojify::Processor.new(root_dir: test_dir, dry_run: true)
      result = processor.process!
      
      expect(result[:total]).to eq(1)
      expect(result[:changed]).to eq(1)
      
      # Verify file was NOT updated in dry run
      content = File.read(test_file)
      expect(content).to eq(original_content)
    end
    
    it "processes multiple file types" do
      # Create test files
      File.write(File.join(test_dir, "test.rb"), "# Ruby 😀")
      File.write(File.join(test_dir, "test.py"), "# Python 🐍")
      File.write(File.join(test_dir, "test.js"), "// JavaScript 🚀")
      
      processor = Demojify::Processor.new(root_dir: test_dir, dry_run: false)
      result = processor.process!
      
      expect(result[:total]).to eq(3)
      expect(result[:changed]).to eq(3)
    end
    
    it "processes files in subdirectories" do
      # Create subdirectory with test file
      subdir = File.join(test_dir, "subdir")
      FileUtils.mkdir_p(subdir)
      test_file = File.join(subdir, "test.rb")
      File.write(test_file, "# Comment 😀")
      
      processor = Demojify::Processor.new(root_dir: test_dir, dry_run: false)
      result = processor.process!
      
      expect(result[:total]).to eq(1)
      expect(result[:changed]).to eq(1)
    end
  end
end
