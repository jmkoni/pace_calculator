require "test_helper"

class PaceTest < Minitest::Test
  def test_calculates_pace_run
    pace = Pace.calculate("pace", activity: "run", distance: "5", pace_length: "mi", distance_length: "mi", time_minutes: "30")
    assert_equal "To run 5 miles in 0:30:00, you need a pace of 6:00/mi.", pace.to_s
  end

  def test_calculates_pace_run_across_units
    pace = Pace.calculate("pace", activity: "run", distance: "10", pace_length: "mi", distance_length: "km", time_minutes: "50")
    assert_equal "To run 10 kilometers in 0:50:00, you need a pace of 8:03/mi.", pace.to_s
  end

  def test_calculates_time_run
    pace = Pace.calculate("time", activity: "run", distance: "5", pace_length: "mi", distance_length: "mi", pace_minutes: "6")
    assert_equal "If you run 5 miles with a pace of 6:00/mi, you'll finish in 0:30:00.", pace.to_s
  end

  def test_calculates_time_run_from_miles_with_a_meter_pace
    pace = Pace.calculate("time", activity: "run", distance: "1", pace_length: "m", distance_length: "mi", pace_seconds: "1")
    assert_equal "If you run 1 mile with a pace of 0:01/m, you'll finish in 0:26:49.", pace.to_s
  end

  def test_calculates_distance_run
    pace = Pace.calculate("distance", activity: "run", pace_length: "mi", distance_length: "mi", pace_minutes: "6", time_minutes: "30")
    assert_equal "If you run at a pace of 6:00/mi for 0:30:00, you will go 5 miles.", pace.to_s
  end

  def test_calculates_fractional_distance
    pace = Pace.calculate("distance", activity: "run", pace_length: "mi", distance_length: "mi", pace_minutes: "3", time_minutes: "10")
    assert_equal "If you run at a pace of 3:00/mi for 0:10:00, you will go 3.33 miles.", pace.to_s
  end

  def test_rounds_pace_to_the_nearest_second
    pace = Pace.calculate("pace", activity: "run", distance: "3", pace_length: "mi", distance_length: "mi", time_minutes: "20")
    assert_equal "To run 3 miles in 0:20:00, you need a pace of 6:40/mi.", pace.to_s
  end

  def test_calculates_pace_swim
    pace = Pace.calculate("pace", activity: "swim", distance: "500", pace_length: "50yd", distance_length: "m", time_minutes: "10")
    assert_equal "To swim 500 meters in 0:10:00, you need a pace of 0:55/50yd.", pace.to_s
  end

  def test_calculates_time_swim
    pace = Pace.calculate("time", activity: "swim", distance: "500", pace_length: "25yd", distance_length: "m", pace_minutes: "2")
    assert_equal "If you swim 500 meters with a pace of 2:00/25yd, you'll finish in 0:43:45.", pace.to_s
  end

  def test_calculates_distance_swim
    pace = Pace.calculate("distance", activity: "swim", pace_length: "50m", distance_length: "m", pace_minutes: "2", time_minutes: "10")
    assert_equal "If you swim at a pace of 2:00/50m for 0:10:00, you will go 250 meters.", pace.to_s
  end

  def test_calculates_pace_row
    pace = Pace.calculate("pace", activity: "row", distance: "2000", pace_length: "500m", distance_length: "m", time_minutes: "8")
    assert_equal "To row 2000 meters in 0:08:00, you need a pace of 2:00/500m.", pace.to_s
  end

  def test_calculates_time_row
    pace = Pace.calculate("time", activity: "row", distance: "2", pace_length: "500m", distance_length: "mi", pace_minutes: "2", pace_seconds: "30")
    assert_equal "If you row 2 miles with a pace of 2:30/500m, you'll finish in 0:16:06.", pace.to_s
  end

  def test_calculates_distance_row
    pace = Pace.calculate("distance", activity: "row", pace_length: "500m", distance_length: "mi", pace_minutes: "2", pace_seconds: "30", time_minutes: "10")
    assert_equal "If you row at a pace of 2:30/500m for 0:10:00, you will go 1.24 miles.", pace.to_s
  end

  def test_uses_singular_unit_for_one
    pace = Pace.calculate("distance", activity: "run", pace_length: "km", distance_length: "km", pace_minutes: "5", time_minutes: "5")
    assert_equal "If you run at a pace of 5:00/km for 0:05:00, you will go 1 kilometer.", pace.to_s
  end

  def test_carries_minutes_into_hours
    pace = Pace.calculate("time", activity: "run", distance: "26.2", pace_length: "mi", distance_length: "mi", pace_minutes: "9")
    assert_equal "If you run 26.2 miles with a pace of 9:00/mi, you'll finish in 3:55:48.", pace.to_s
  end
end
