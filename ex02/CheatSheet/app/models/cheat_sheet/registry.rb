require "json"

module CheatSheet
  class Registry
    SEED_PATH = Rails.root.join("db", "seeds", "cheat_sheet.json")

    EXCLUDED = %w[Resources About].freeze

    class << self
      def sheet
        @sheet ||= load_sheet
      end

      def section_slugs
        nav_items.map { |item| item[:slug] }
      end

      def section_for(slug)
        sheet.sections.find { |s| slugify(s.title) == slug }
      end

      def nav_items
        @nav_items ||= build_nav_items
      end

      def all_tables
        @all_tables ||= collect_all_tables
      end

      def reset!
        @sheet = nil
        @nav_items = nil
        @all_tables = nil
      end

      private

      def load_sheet
        data = JSON.parse(File.read(SEED_PATH), symbolize_names: true)
        build_sheet(data)
      end

      def build_sheet(data)
        built = Sheet.new("CheatSheet")

        data[:sections].each do |section_data|
          next if EXCLUDED.include?(section_data[:title])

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

          built.add_section(section)
        end

        built
      end

      def build_nav_items
        sheet.sections.map do |section|
          subtitles = section.contents.select { |c| c.is_a?(Subtitle) }
          {
            slug: slugify(section.title),
            title: section.title,
            subsections: subtitles.map { |s| { anchor: s.anchor, title: s.body } }
          }
        end
      end

      def collect_all_tables
        tables = []
        sheet.sections.each do |section|
          section.contents.each do |content|
            tables << content if content.is_a?(Table)
          end
        end
        tables
      end

      def slugify(text)
        text.downcase.gsub(/[^a-z0-9\s]/, "").strip.gsub(/\s+/, "-")
      end
    end
  end
end
