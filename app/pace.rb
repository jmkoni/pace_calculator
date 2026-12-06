# frozen_string_literal: true

# Holds a workout's inputs; each subclass calculates the missing one and describes the result.
class Pace
  def self.calculate(type, **inputs)
    CALCULATIONS.fetch(type).new(**inputs)
  end

  def initialize(activity:, pace_length:, distance_length:, distance: nil,
    pace_minutes: nil, pace_seconds: nil, time_hours: nil, time_minutes: nil, time_seconds: nil)
    @activity = activity
    @pace_length = pace_length
    @distance_length = distance_length
    @distance = distance.to_f
    @pace_in_seconds = ConverterService.convert_to_seconds(0, pace_minutes.to_f, pace_seconds.to_f)
    @time_in_seconds = ConverterService.convert_to_seconds(time_hours.to_f, time_minutes.to_f, time_seconds.to_f)
  end

  private

  attr_reader :activity, :pace_length, :distance_length, :distance, :pace_in_seconds, :time_in_seconds

  def distance_in_pace_lengths
    ConverterService.convert_length(distance, distance_length, pace_length)
  end

  def distance_text
    number = display_number(distance)
    unit = Unit.fetch(distance_length)
    "#{number} #{(number == 1) ? unit.singular : unit.plural}"
  end

  def pace_text
    minutes, seconds = pace_in_seconds.round.divmod(60)
    format("%d:%02d/%s", minutes, seconds, pace_length)
  end

  def time_text
    minutes, seconds = time_in_seconds.round.divmod(60)
    hours, minutes = minutes.divmod(60)
    format("%d:%02d:%02d", hours, minutes, seconds)
  end

  def display_number(number)
    rounded = number.round(2)
    (rounded == rounded.to_i) ? rounded.to_i : rounded
  end

  class PaceCalculation < Pace
    def initialize(**)
      super
      @pace_in_seconds = time_in_seconds / distance_in_pace_lengths
    end

    def to_s
      "To #{activity} #{distance_text} in #{time_text}, you need a pace of #{pace_text}."
    end
  end

  class TimeCalculation < Pace
    def initialize(**)
      super
      @time_in_seconds = pace_in_seconds * distance_in_pace_lengths
    end

    def to_s
      "If you #{activity} #{distance_text} with a pace of #{pace_text}, you'll finish in #{time_text}."
    end
  end

  class DistanceCalculation < Pace
    def initialize(**)
      super
      pace_lengths_covered = time_in_seconds.fdiv(pace_in_seconds)
      @distance = ConverterService.convert_length(pace_lengths_covered, pace_length, distance_length)
    end

    def to_s
      "If you #{activity} at a pace of #{pace_text} for #{time_text}, you will go #{distance_text}."
    end
  end

  CALCULATIONS = {
    "pace" => PaceCalculation,
    "time" => TimeCalculation,
    "distance" => DistanceCalculation
  }.freeze
end
