module CheatSheet
  # Extracts column headers and row data from an HTML <table> node.
  module TableParser
    class << self
      def parse(element)
        { type: "table", columns: headers(element), rows: rows(element) }
      end

      private

      def headers(element)
        cells = element.css("thead th, thead td")
        cells = element.at("tr")&.css("th, td") || [] if cells.empty?
        cells.map { |cell| cell.text.strip }
      end

      def rows(element)
        body = collect_rows(element.css("tbody tr"), "td")
        body.empty? ? collect_rows(element.css("tr").drop(1), "td, th") : body
      end

      def collect_rows(row_nodes, cell_selector)
        row_nodes.map { |row| row_cells(row, cell_selector) }.reject(&:empty?)
      end

      def row_cells(row, cell_selector)
        row.css(cell_selector).map { |cell| cell.inner_html.strip }
      end
    end
  end
end
