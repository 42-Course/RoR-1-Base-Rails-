# Append-only text log of timestamped entries persisted to a file on disk.
class LogBook
  PATH = Rails.root.join("entry_log.txt")
  TIMESTAMP_FORMAT = "%d/%m/%Y %H:%M:%S".freeze

  class << self
    def entries
      return [] unless File.exist?(PATH)

      File.readlines(PATH).map(&:strip).reject(&:empty?).reverse
    end

    def add(text)
      cleaned = text.to_s.strip
      return if cleaned.empty?

      File.open(PATH, "a") { |file| file.write(line_for(cleaned)) }
    end

    private

    def line_for(text)
      "#{Time.now.strftime(TIMESTAMP_FORMAT)} : #{text}\n"
    end
  end
end
