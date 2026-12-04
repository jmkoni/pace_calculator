require "test_helper"

class ConverterServiceTest < Minitest::Test
  def test_converts_hours_minutes_and_seconds_to_seconds
    assert_equal 3723, ConverterService.convert_to_seconds(1, 2, 3)
  end

  def test_returns_the_same_distance_for_the_same_unit
    assert_equal 5.0, ConverterService.convert_length(5.0, "km", "km")
  end

  def test_converts_kilometers_to_meters
    assert_in_delta 5000, ConverterService.convert_length(5, "km", "m")
  end

  def test_converts_miles_to_meters
    assert_in_delta 1609.344, ConverterService.convert_length(1, "mi", "m")
  end

  def test_converts_meters_to_miles
    assert_in_delta 1, ConverterService.convert_length(1609.344, "m", "mi")
  end

  def test_converts_meters_to_rowing_splits
    assert_in_delta 4, ConverterService.convert_length(2000, "m", "500m")
  end

  def test_converts_meters_to_yard_pool_lengths
    assert_in_delta 10.936, ConverterService.convert_length(500, "m", "50yd"), 0.001
  end

  def test_raises_for_an_unknown_unit
    assert_raises(KeyError) { ConverterService.convert_length(1, "furlong", "m") }
  end
end
