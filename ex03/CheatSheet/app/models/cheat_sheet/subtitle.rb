module CheatSheet
  class Subtitle < Content
    def anchor
      body.downcase.gsub(/[^a-z0-9\s]/, "").strip.gsub(/\s+/, "-")
    end

    def render
      "<h4 id=\"#{anchor}\" class=\"cs-subtitle\">#{CGI.escapeHTML(body)}</h4>"
    end
  end
end
