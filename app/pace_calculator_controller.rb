# frozen_string_literal: true

class PaceCalculatorController < Sinatra::Base
  set :erb, escape_html: true
  set :public_folder, File.expand_path("../public", __dir__)

  helpers do
    def active_activity
      @form.activity || Activity.default
    end

    def form_for(activity)
      (activity == @form.activity) ? @form : PaceForm.new
    end
  end

  get "/" do
    @form = PaceForm.new
    erb :pace
  end

  get "/pace" do
    @form = PaceForm.new(params)
    if @form.submitted?
      @error = @form.error
      @result = @form.result unless @error
    end
    erb :pace
  end
end
