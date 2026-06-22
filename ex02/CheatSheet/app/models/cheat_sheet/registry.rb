require "json"

module CheatSheet
  # Loads the scraped cheat sheet JSON into a memoized Sheet and derives the
  # navigation metadata and flat table list used across the application.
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
        sheet.sections.find { |section| slugify(section.title) == slug }
      end

      def nav_items
        @nav_items ||= build_nav_items
      end

      def all_tables
        @all_tables ||= sheet.sections.flat_map { |section| tables_in(section) }
      end

      def reset
        @sheet = nil
        @nav_items = nil
        @all_tables = nil
      end

      private

      def load_sheet
        data = JSON.parse(File.read(SEED_PATH), symbolize_names: true)
        SheetBuilder.build(data, title: "CheatSheet", excluded: EXCLUDED)
      end

      def tables_in(section)
        section.contents.select { |content| content.is_a?(Table) }
      end

      def build_nav_items
        sheet.sections.map { |section| nav_item(section) }
      end

      def nav_item(section)
        title = section.title
        { slug: slugify(title), title: title, subsections: subsections(section) }
      end

      def subsections(section)
        section.contents.select { |content| content.is_a?(Subtitle) }
               .map { |subtitle| { anchor: subtitle.anchor, title: subtitle.body } }
      end

      def slugify(text)
        text.downcase.gsub(/[^a-z0-9\s]/, "").strip.gsub(/\s+/, "-")
      end
    end
  end
end
