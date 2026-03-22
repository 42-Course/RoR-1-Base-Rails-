module CheatSheet
  class Table < Content
    attr_reader :columns, :rows

    def initialize(columns)
      @columns = columns
      @rows    = []
    end

    def add_row(*cells)
      adjusted = cells[0, @columns.size] || []
      adjusted << "" while adjusted.size < @columns.size
      @rows << adjusted
      self
    end

    def render
      header_cells = @columns.map { |c| "<th>#{CGI.escapeHTML(c)}</th>" }.join
      body_rows = @rows.map do |row|
        cells = row.map { |cell| "<td>#{cell}</td>" }.join
        "<tr>#{cells}</tr>"
      end.join("\n")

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
  end
end
