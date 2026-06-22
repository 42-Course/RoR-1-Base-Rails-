require "open-uri"
require "nokogiri"
require "json"

module CheatSheet
  # Downloads the public Rails beginner cheat sheet and converts its HTML
  # into a normalized hash of sections and content elements.
  class Scraper
    URL = "https://www.pragtob.info/rails-beginner-cheatsheet/"
    OUTPUT_PATH = "db/seeds/cheat_sheet.json"

    SELECTOR = "h1, h2, h3, h4, p, table, ul".freeze
    SKIP_ANCESTORS = %w[footer nav header].freeze
    NESTED_ANCESTORS = { "p" => %w[li td th table], "ul" => %w[li ul ol] }.freeze

    class << self
      def scrape(source_url = URL)
        document = Nokogiri::HTML(URI.open(source_url))
        { url: source_url, sections: build_sections(document) }
      end

      def scrape_and_save(source_url = URL)
        data = scrape(source_url)
        write_seed(data)
        data
      end

      private

      def write_seed(data)
        path = Rails.root.join(OUTPUT_PATH)
        FileUtils.mkdir_p(File.dirname(path))
        File.write(path, JSON.pretty_generate(data))
        puts "Saved cheat sheet data to #{path}"
      end

      def build_sections(document)
        nodes = document.css(SELECTOR).reject { |element| nested_skip?(element) }
        nodes.each_with_object([]) { |element, sections| append(sections, element) }
      end

      def append(sections, element)
        if element.name == "h1"
          sections << new_section(element)
        else
          add_element(sections.last, element)
        end
      end

      def new_section(element)
        { title: element.text.strip, elements: [] }
      end

      def add_element(section, element)
        return unless section

        item = element_item(element)
        section[:elements] << item if item
      end

      def element_item(element)
        case element.name
        when "p"     then paragraph_item(element)
        when "table" then TableParser.parse(element)
        when "ul"    then list_item(element)
        else              { type: "subtitle", content: element.text.strip }
        end
      end

      def paragraph_item(element)
        html = element.inner_html.strip
        return if html.empty?

        { type: "paragraph", content: html }
      end

      def list_item(element)
        { type: "list", items: element.css("> li").map { |li| li.inner_html.strip } }
      end

      def nested_skip?(element)
        return true if ancestor?(element, SKIP_ANCESTORS)

        forbidden = NESTED_ANCESTORS[element.name]
        forbidden ? ancestor?(element, forbidden) : false
      end

      def ancestor?(element, names)
        element.ancestors.any? { |ancestor| names.include?(ancestor.name) }
      end
    end
  end
end
