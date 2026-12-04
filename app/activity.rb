# frozen_string_literal: true

Activity = Data.define(:key, :name, :pace_lengths)

class Activity
  ALL = [
    new(key: "run", name: "Running", pace_lengths: %w[mi km m]),
    new(key: "row", name: "Rowing", pace_lengths: %w[500m]),
    new(key: "swim", name: "Swimming", pace_lengths: %w[50yd 25yd 50m 25m])
  ].freeze

  def self.find(key)
    ALL.find { |activity| activity.key == key }
  end

  def self.default
    ALL.first
  end
end
