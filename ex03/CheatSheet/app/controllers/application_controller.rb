# Serves cheat sheet pages and the persistent log book feature.
# :reek:InstanceVariableAssumption
class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  def show
    @slug = params[:page] || CheatSheet::Registry.section_slugs.first
    @section = CheatSheet::Registry.section_for(@slug)
    @title = @section&.title || "CheatSheet"
  end

  def log_book
    @title = "Log Book"
    @entries = LogBook.entries
  end

  def write_log
    LogBook.add(params[:entry])
    redirect_to log_book_path
  end
end
