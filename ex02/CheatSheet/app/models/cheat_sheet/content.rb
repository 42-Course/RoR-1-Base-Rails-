require "cgi"

module CheatSheet
  # Abstract base for a renderable piece of cheat sheet content.
  class Content
    attr_reader :body

    def initialize(body)
      @body = body
    end

    def render
      raise NotImplementedError, "#{self.class} must implement #render"
    end

    def to_s
      render
    end
  end
end
