# frozen_string_literal: true

module Demojify
  # Processes files in a directory tree to convert emoji
  class Processor
    attr_reader :root_dir, :dry_run, :file_count, :changed_count
    
    def initialize(root_dir: ".", dry_run: false)
      @root_dir = File.expand_path(root_dir)
      @dry_run = dry_run
      @file_count = 0
      @changed_count = 0
    end
    
    # Process all script files in the directory tree
    def process!
      find_script_files.each do |file_path|
        process_file(file_path)
      end
      
      { total: @file_count, changed: @changed_count }
    end
    
    private
    
    # Find all script files (ruby, python, javascript, shell, etc.)
    def find_script_files
      extensions = %w[.rb .py .js .sh .bash .zsh .pl .php .java .c .cpp .h .hpp .go .rs .ts .tsx .jsx]
      
      Dir.glob(File.join(@root_dir, "**", "*")).select do |path|
        File.file?(path) && extensions.any? { |ext| path.end_with?(ext) }
      end
    end
    
    # Process a single file
    def process_file(file_path)
      @file_count += 1
      
      # Read the file
      original_content = File.read(file_path, encoding: "utf-8")
      
      # Convert emoji
      converted_content = Converter.convert(original_content)
      
      # Check if content changed
      if original_content != converted_content
        @changed_count += 1
        
        unless @dry_run
          # Write back to file
          File.write(file_path, converted_content, encoding: "utf-8")
        end
        
        puts "#{@dry_run ? '[DRY RUN] ' : ''}Converted: #{file_path}"
      end
    rescue => e
      warn "Error processing #{file_path}: #{e.message}"
    end
  end
end
