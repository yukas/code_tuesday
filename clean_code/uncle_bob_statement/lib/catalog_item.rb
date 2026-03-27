# frozen_string_literal: true

require_relative "tax"
require_relative "discount"

module UbConferenceCenter
  class CatalogItem
    attr_reader :type, :price, :tax, :discount

    def self.create(type:, price:, tax_rate:, discount_days: nil, discount_rate: nil)
      new(
        type: type,
        price: price,
        tax: Tax.new(tax_rate),
        discount: (Discount.new(days: discount_days, rate: discount_rate) if discount_days)
      )
    end

    def initialize(type:, price:, tax:, discount:)
      @type = type
      @price = price
      @tax = tax
      @discount = discount
    end

    def calculate_rent_price(days)
      base_price = price * days
      return base_price unless discount&.eligable?(days)

      (base_price * (1 - discount.rate)).round
    end

    def calculate_rent_tax(price)
      tax.calculate(price)
    end

    def self.small_room
      create(type: :small_room, price: 100, tax_rate: 0.05, discount_days: 5, discount_rate: 0.1)
    end

    def self.large_room
      create(type: :large_room, price: 150, tax_rate: 0.05, discount_days: 5, discount_rate: 0.1)
    end

    def self.projector
      create(type: :projector, price: 50, tax_rate: 0.05)
    end

    def self.coffee
      create(type: :coffee, price: 10, tax_rate: 0.0)
    end

    def self.cookies
      create(type: :cookies, price: 15, tax_rate: 0.0)
    end
  end
end
