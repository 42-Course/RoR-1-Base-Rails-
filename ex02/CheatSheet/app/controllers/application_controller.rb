# Serves cheat sheet pages and the quick-search table overview.
# :reek:InstanceVariableAssumption
class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  def show
    @slug = params[:page] || CheatSheet::Registry.section_slugs.first
    @section = CheatSheet::Registry.section_for(@slug)
    @title = @section&.title || "CheatSheet"
  end

  def quick_search
    @title = "Quick search"
    @tables = CheatSheet::Registry.all_tables
  end
end
