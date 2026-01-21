class HomeController < ApplicationController
  def index
    render template: "home/index", formats: :json
  end
end
