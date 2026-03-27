# frozen_string_literal: true

require_relative "promo_item"

module UbConferenceCenter
  class Promotion
    def initialize(required:, free_type:, free_days:)
      @required = required
      @free_type = free_type
      @free_days = free_days
    end

    def free_items(rented_items)
      if @required.all? { |req| rented_items.any? { |item| item.type == req[:type] && item.days == req[:days] } }
        [PromoItem.new(type: @free_type, free_days: @free_days)]
      else
        []
      end
    end

    def self.free_cookies
      new(required: [
        {type: :large_room, days: 5},
        {type: :coffee, days: 5}
      ], free_type: :cookies, free_days: 5)
    end
  end
end
