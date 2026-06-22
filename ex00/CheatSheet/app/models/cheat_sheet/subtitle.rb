module CheatSheet
  # Renders a section subtitle heading.
  class Subtitle < Content
    def render
      "<h4 class=\"cs-subtitle\">#{CGI.escapeHTML(body)}</h4>"
    end
  end
end
