module CheatSheet
  # The full cheat sheet: an ordered collection of sections.
  class Sheet
    attr_reader :title, :sections

    def initialize(title)
      @title    = title
      @sections = []
    end

    def add_section(section)
      @sections << section
      self
    end
  end
end
