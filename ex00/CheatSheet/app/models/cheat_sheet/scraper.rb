require "open-uri"
require "nokogiri"
require "json"

module CheatSheet
  class Scraper
    URL = "https://www.pragtob.info/rails-beginner-cheatsheet/"
    OUTPUT_PATH = "db/seeds/cheat_sheet.json"

    class << self
      def scrape(source_url = URL)
        doc = Nokogiri::HTML(URI.open(source_url))
        parse(doc, source_url)
      end

      def scrape_and_save(source_url = URL)
        data = scrape(source_url)
        path = Rails.root.join(OUTPUT_PATH)
        FileUtils.mkdir_p(File.dirname(path))
        File.write(path, JSON.pretty_generate(data))
        puts "Saved cheat sheet data to #{path}"
        data
      end

      private

      def parse(doc, source_url)
        sections = []
        current_section = nil

        doc.css("h1, h2, h3, h4, p, table, ul").each do |el|
          next if nested_skip?(el)

          case el.name
          when "h1"
            current_section = { title: el.text.strip, elements: [] }
            sections << current_section
          when "h2", "h3", "h4"
            next unless current_section
            current_section[:elements] << { type: "subtitle", content: el.text.strip }
          when "p"
            next unless current_section
            html = el.inner_html.strip
            next if html.empty?
            current_section[:elements] << { type: "paragraph", content: html }
          when "table"
            next unless current_section
            current_section[:elements] << parse_table(el)
          when "ul"
            next unless current_section
            current_section[:elements] << parse_list(el)
          end
        end

        { url: source_url, sections: sections }
      end

      def nested_skip?(el)
        # Skip anything inside a footer, nav, or header
        return true if el.ancestors.any? { |a| %w[footer nav header].include?(a.name) }

        case el.name
        when "p"
          el.ancestors.any? { |a| %w[li td th table].include?(a.name) }
        when "ul"
          el.ancestors.any? { |a| %w[li ul ol].include?(a.name) }
        else
          false
        end
      end

      def parse_table(table)
        headers = table.css("thead th, thead td").map { |cell| cell.text.strip }

        if headers.empty?
          first_row = table.at("tr")
          headers = first_row&.css("th, td")&.map { |c| c.text.strip } || []
        end

        rows = []
        table.css("tbody tr").each do |tr|
          cells = tr.css("td").map { |cell| cell.inner_html.strip }
          rows << cells unless cells.empty?
        end

        if rows.empty?
          table.css("tr").drop(1).each do |tr|
            cells = tr.css("td, th").map { |cell| cell.inner_html.strip }
            rows << cells unless cells.empty?
          end
        end

        { type: "table", columns: headers, rows: rows }
      end

      def parse_list(ul)
        items = ul.css("> li").map { |li| li.inner_html.strip }
        { type: "list", items: items }
      end
    end
  end
end
