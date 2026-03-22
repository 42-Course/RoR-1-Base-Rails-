module CheatSheet
  class Title < Content
    def render
      "<h1 class=\"cs-title\">#{CGI.escapeHTML(body)}</h1>"
    end
  end
end
