class DoctorsController < ApplicationController
  def show
    @d1 = Doctor.find(1)
    @d2 = Doctor.find(2)
    @d3 = Doctor.find(3)
  end
end
