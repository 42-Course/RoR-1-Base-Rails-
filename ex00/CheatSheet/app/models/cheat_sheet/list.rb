module CheatSheet
  class List < Content
    def initialize(items)
      @items = items
    end

    def render
      list_items = @items.map { |item| "<li>#{item}</li>" }.join("\n")
      "<ul class=\"cs-list\">\n#{list_items}\n</ul>"
    end
  end
end
