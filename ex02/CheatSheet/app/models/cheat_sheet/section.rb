module CheatSheet
  # A titled group of cheat sheet content objects.
  class Section
    attr_reader :contents, :title

    def initialize(title)
      @title = title
      @contents = [CheatSheet::Title.new(title)]
    end

    def add(content)
      @contents << content
      self
    end
  end
end
