class LogLineParser
  def initialize(line)
    @line = line
    pattern = /\[(?<log_level>\w+)\]\: (?<message>[a-zA-Z\s]+)/
    @match_data = pattern.match(line)
  end

  def message
    @match_data[:message].strip
  end

  def log_level
    @match_data[:log_level].downcase
  end

  def reformat
    "#{message} (#{log_level})"
  end
end
