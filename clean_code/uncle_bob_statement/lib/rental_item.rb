# frozen_string_literal: true

module UbConferenceCenter
  RentalItem = Struct.new(:type, :days, :unit_price, :price, :tax, keyword_init: true)
end
