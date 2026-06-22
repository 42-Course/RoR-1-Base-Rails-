module CheatSheet
  # Builds a Sheet of sections and content objects from scraped JSON data,
  # skipping any sections whose titles are excluded.
  module SheetBuilder
    TEXT_TYPES = { "subtitle" => Subtitle, "paragraph" => Paragraph }.freeze

    class << self
      def build(data, title:, excluded: [])
        sheet = Sheet.new(title)
        included(data, excluded).each { |section_data| sheet.add_section(section(section_data)) }
        sheet
      end

      private

      def included(data, excluded)
        data[:sections].reject { |section_data| excluded.include?(section_data[:title]) }
      end

      def section(section_data)
        section = Section.new(section_data[:title])
        contents(section_data).each { |content| section.add(content) }
        section
      end

      def contents(section_data)
        section_data[:elements].map { |element| content(element) }.compact
      end

      def content(element)
        type = element[:type]
        klass = TEXT_TYPES[type]
        return klass.new(element[:content]) if klass

        case type
        when "table" then table(element)
        when "list"  then List.new(element[:items])
        end
      end

      def table(element)
        table = Table.new(element[:columns])
        element[:rows].each { |row| table.add_row(*row) }
        table
      end
    end
  end
end
