require "cgi"

module CheatSheet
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
