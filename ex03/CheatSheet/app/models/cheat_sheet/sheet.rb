module CheatSheet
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
