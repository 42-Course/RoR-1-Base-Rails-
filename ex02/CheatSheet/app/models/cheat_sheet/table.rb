module CheatSheet
  # Renders a bordered HTML table, padding every row to the column count.
  class Table < Content
    attr_reader :columns, :rows

    def initialize(columns)
      @columns = columns
      @rows    = []
    end

    def add_row(*cells)
      width = @columns.size
      row = cells.first(width)
      row << "" while row.size < width
      @rows << row
      self
    end

    def render
      <<~HTML
        <table class="table table-bordered table-hover table-sm cs-table">
          <thead class="table-dark">
            <tr>#{header_cells}</tr>
          </thead>
          <tbody>
            #{body_rows}
          </tbody>
        </table>
      HTML
    end

    private

    def header_cells
      @columns.map { |column| "<th>#{CGI.escapeHTML(column)}</th>" }.join
    end

    def body_rows
      @rows.map { |row| "<tr><td>#{row.join('</td><td>')}</td></tr>" }.join("\n")
    end
  end
end
