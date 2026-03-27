# frozen_string_literal: true

require_relative "catalog_item"
require_relative "rental_item"
require_relative "promotion"
require_relative "totals"

module UbConferenceCenter
  class Statement
    attr_reader :customer_name

    def initialize(customer_name, promotions: [Promotion.free_cookies])
      @customer_name = customer_name
      @promotions = promotions

      @subtotal = 0
      @tax = 0
      @items = []
    end

    def rent(item, days)
      rent_price = item.calculate_rent_price(days)
      rent_tax = item.calculate_rent_tax(rent_price)

      @subtotal += rent_price
      @tax += rent_tax

      @items << RentalItem.new(type: item.type, days: days, unit_price: item.price, price: rent_price, tax: rent_tax)
    end

    def items
      statement_items = @items.map(&:dup)

      free_items = @promotions.flat_map { |promotion| promotion.free_items(@items) }
      free_items.each do |item|
        statement_items <<
          RentalItem.new(type: item.type, days: item.free_days, unit_price: 0, price: 0, tax: 0)
      end

      statement_items
    end

    def totals
      Totals.new(subtotal: @subtotal, tax: @tax)
    end
  end
end
