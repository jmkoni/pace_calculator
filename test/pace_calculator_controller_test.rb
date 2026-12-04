require "test_helper"

class PaceCalculatorControllerTest < Minitest::Test
  include Rack::Test::Methods

  RUN_PACE = {calculate: "pace", activity: "run", distance: "5", distance_length: "mi", pace_length: "mi",
              time_hours: "", time_minutes: "30", time_seconds: "", pace_minutes: "", pace_seconds: ""}.freeze

  def app
    PaceCalculatorController
  end

  def test_shows_the_calculator
    get "/"

    assert last_response.ok?
    assert_includes last_response.body, "<h1>Pace Calculator</h1>"
  end

  def test_shows_the_result
    get "/pace", RUN_PACE

    assert_includes last_response.body, "To run 5 miles in 0:30:00, you need a pace of 6:00/mi."
  end

  def test_keeps_the_submitted_values_and_tab
    get "/pace", RUN_PACE.merge(activity: "swim", pace_length: "25m", distance: "400", distance_length: "m")

    assert_includes last_response.body, %(<div id="swim" class="tabcontent">)
    assert_includes last_response.body, %(<div id="run" class="tabcontent" hidden>)
    assert_includes last_response.body, %(name="distance" value="400")
    assert_includes last_response.body, %(<option value="25m" selected>)
  end

  def test_requires_the_inputs_for_the_calculation
    get "/pace", RUN_PACE.merge(distance: "")

    assert_includes last_response.body, "If calculating pace, distance and time are required."
  end

  def test_handles_missing_params
    get "/pace", calculate: "time", activity: "run", distance_length: "mi", pace_length: "mi"

    assert last_response.ok?
    assert_includes last_response.body, "If calculating time, distance and pace are required."
  end

  def test_requires_positive_distance
    get "/pace", RUN_PACE.merge(distance: "0")

    assert_includes last_response.body, "Distance must be greater than zero."
  end

  def test_rejects_negative_inputs
    get "/pace", RUN_PACE.merge(time_minutes: "-30")

    assert_includes last_response.body, "Time must be greater than zero."
  end

  def test_requires_positive_pace
    get "/pace", RUN_PACE.merge(calculate: "distance", pace_seconds: "0")

    assert_includes last_response.body, "Pace must be greater than zero."
  end

  def test_rejects_a_pace_unit_from_another_activity
    get "/pace", RUN_PACE.merge(pace_length: "500m")

    assert_includes last_response.body, "Please select a valid value for distance and/or pace type."
  end

  def test_rejects_an_unknown_activity_without_echoing_it
    get "/pace", RUN_PACE.merge(activity: "<script>alert(1)</script>")

    assert_includes last_response.body, "Please select a valid activity."
    refute_includes last_response.body, "<script>alert(1)</script>"
  end

  def test_escapes_submitted_values
    get "/pace", RUN_PACE.merge(distance: %("><script>alert(1)</script>))

    refute_includes last_response.body, "<script>alert(1)</script>"
    assert_includes last_response.body, "&lt;script&gt;"
  end

  def test_ignores_requests_without_a_calculation
    get "/pace", activity: "run"

    assert last_response.ok?
    refute_includes last_response.body, %(class="error")
  end

  def test_serves_the_stylesheet_and_script
    get "/css/styles.css"
    assert last_response.ok?

    get "/scripts.js"
    assert last_response.ok?
  end
end
