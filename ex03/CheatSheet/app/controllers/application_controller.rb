class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  LOG_FILE = Rails.root.join("entry_log.txt")

  def show
    @slug = params[:page] || CheatSheet::Registry.section_slugs.first
    @section = CheatSheet::Registry.section_for(@slug)
    @title = @section&.title || "CheatSheet"
  end

  def log_book
    @title = "Log Book"
    @entries = read_entries
  end

  def write_log
    text = params[:entry]&.strip
    if text.present?
      timestamp = Time.now.strftime("%d/%m/%Y %H:%M:%S")
      line = "#{timestamp} : #{text}\n"
      File.open(LOG_FILE, "a") { |f| f.write(line) }
    end
    redirect_to log_book_path
  end

  private

  def read_entries
    return [] unless File.exist?(LOG_FILE)
    File.readlines(LOG_FILE).map(&:strip).reject(&:empty?).reverse
  end
end
