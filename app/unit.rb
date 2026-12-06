# frozen_string_literal: true

Unit = Data.define(:meters, :singular, :plural)

class Unit
  ALL = {
    "mi" => new(meters: 1609.344, singular: "mile", plural: "miles"),
    "km" => new(meters: 1000.0, singular: "kilometer", plural: "kilometers"),
    "m" => new(meters: 1.0, singular: "meter", plural: "meters"),
    "500m" => new(meters: 500.0, singular: "500 meters", plural: "500 meters"),
    "50m" => new(meters: 50.0, singular: "50 meters", plural: "50 meters"),
    "25m" => new(meters: 25.0, singular: "25 meters", plural: "25 meters"),
    "50yd" => new(meters: 45.72, singular: "50 yards", plural: "50 yards"),
    "25yd" => new(meters: 22.86, singular: "25 yards", plural: "25 yards")
  }.freeze

  DISTANCES = %w[mi km m].freeze

  def self.fetch(key)
    ALL.fetch(key)
  end
end
