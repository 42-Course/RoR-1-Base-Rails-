# Serves cheat sheet pages, selecting the section from the request slug.
# :reek:InstanceVariableAssumption
class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  def show
    @slug = params[:page] || CheatSheet::Registry.section_slugs.first
    @section = CheatSheet::Registry.section_for(@slug)
    @title = @section&.title || "NewCheatSheet"
  end
end
