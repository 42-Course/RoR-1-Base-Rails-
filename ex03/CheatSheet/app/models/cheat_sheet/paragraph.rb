module CheatSheet
  # Renders a paragraph of cheat sheet prose.
  class Paragraph < Content
    def render
      "<p class=\"cs-paragraph\">#{body}</p>"
    end
  end
end
