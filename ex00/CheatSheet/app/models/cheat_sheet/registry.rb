require "json"

module CheatSheet
  class Registry
    SEED_PATH = Rails.root.join("db", "seeds", "cheat_sheet.json")

    class << self
      def sheet
        @sheet ||= load_sheet
      end

      def sections
        sheet.sections
      end

      def reset!
        @sheet = nil
      end

      private

      def load_sheet
        data = JSON.parse(File.read(SEED_PATH), symbolize_names: true)
        build_sheet(data)
      end

      def build_sheet(data)
        sheet = Sheet.new("CheatSheet")

        data[:sections].each do |section_data|
          section = Section.new(section_data[:title])

          section_data[:elements].each do |el|
            case el[:type]
            when "subtitle"
              section.add(Subtitle.new(el[:content]))
            when "paragraph"
              section.add(Paragraph.new(el[:content]))
            when "table"
              table = Table.new(el[:columns])
              el[:rows].each { |row| table.add_row(*row) }
              section.add(table)
            when "list"
              section.add(List.new(el[:items]))
            end
          end

          sheet.add_section(section)
        end

        sheet
      end
    end
  end
end
