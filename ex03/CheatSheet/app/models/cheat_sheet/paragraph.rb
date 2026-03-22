module CheatSheet
  class Paragraph < Content
    def render
      "<p class=\"cs-paragraph\">#{body}</p>"
    end
  end
end
