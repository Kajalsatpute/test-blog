class HomeController < ApplicationController
  around_action :measure_time

  def index
    @users = User.all
  end

  private

  def measure_time
    start_time = Time.current

    yield

    end_time = Time.current

    Rails.logger.info "Execution Time: #{end_time - start_time} seconds"
  end
end
