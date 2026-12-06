# frozen_string_literal: true

# Normalizes and validates the calculator's query params.
class PaceForm
  INPUT_FIELDS = {
    "distance" => %w[distance],
    "pace" => %w[pace_minutes pace_seconds],
    "time" => %w[time_hours time_minutes time_seconds]
  }.freeze

  REQUIRED_INPUTS = {
    "pace" => %w[distance time],
    "time" => %w[distance pace],
    "distance" => %w[pace time]
  }.freeze

  FIELDS = (%w[activity pace_length distance_length] + INPUT_FIELDS.values.flatten).freeze

  attr_reader :calculation

  def initialize(params = {})
    @calculation = params["calculate"].to_s
    @values = FIELDS.to_h { |field| [field, params[field].to_s.strip] }
  end

  def [](field)
    @values.fetch(field)
  end

  def activity
    Activity.find(self["activity"])
  end

  def submitted?
    REQUIRED_INPUTS.key?(calculation)
  end

  def error
    return "Please select a valid activity." unless activity
    return "Please select a valid value for distance and/or pace type." unless valid_units?
    return missing_inputs_error if required_inputs.any? { |input| blank?(input) }

    nonpositive_input = required_inputs.find { |input| !positive?(input) }
    "#{nonpositive_input.capitalize} must be greater than zero." if nonpositive_input
  end

  def result
    Pace.calculate(calculation, **@values.transform_keys(&:to_sym))
  end

  private

  def required_inputs
    REQUIRED_INPUTS.fetch(calculation)
  end

  def missing_inputs_error
    "If calculating #{calculation}, #{required_inputs.join(" and ")} are required."
  end

  def valid_units?
    activity.pace_lengths.include?(self["pace_length"]) &&
      Unit::DISTANCES.include?(self["distance_length"])
  end

  def blank?(input)
    INPUT_FIELDS.fetch(input).all? { |field| self[field].empty? }
  end

  def positive?(input)
    numbers = INPUT_FIELDS.fetch(input).map { |field| self[field].to_f }
    numbers.none?(&:negative?) && numbers.sum.positive?
  end
end
