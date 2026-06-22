require "json"

module CheatSheet
  # Loads the scraped cheat sheet JSON and builds the in-memory tree of
  # sections and content objects, memoizing the result for reuse.
  class Registry
    SEED_PATH = Rails.root.join("db", "seeds", "cheat_sheet.json")
    TEXT_TYPES = { "subtitle" => Subtitle, "paragraph" => Paragraph }.freeze

    class << self
      def sheet
        @sheet ||= load_sheet
      end

      def sections
        sheet.sections
      end

      def reset
        @sheet = nil
      end

      private

      def load_sheet
        data = JSON.parse(File.read(SEED_PATH), symbolize_names: true)
        build_sheet(data)
      end

      def build_sheet(data)
        sheet = Sheet.new("CheatSheet")
        data[:sections].each { |section_data| sheet.add_section(build_section(section_data)) }
        sheet
      end

      def build_section(section_data)
        section = Section.new(section_data[:title])
        contents(section_data).each { |content| section.add(content) }
        section
      end

      def contents(section_data)
        section_data[:elements].map { |element| build_content(element) }.compact
      end

      def build_content(element)
        type = element[:type]
        text_class = TEXT_TYPES[type]
        return text_class.new(element[:content]) if text_class

        case type
        when "table" then build_table(element)
        when "list"  then List.new(element[:items])
        end
      end

      def build_table(element)
        table = Table.new(element[:columns])
        element[:rows].each { |row| table.add_row(*row) }
        table
      end
    end
  end
end
