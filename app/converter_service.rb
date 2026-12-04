# frozen_string_literal: true

class ConverterService
  def self.convert_to_seconds(hours, minutes, seconds)
    (hours * 60 * 60) + (minutes * 60) + seconds
  end

  def self.convert_length(distance, from, to)
    distance * Unit.fetch(from).meters / Unit.fetch(to).meters
  end
end
