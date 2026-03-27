# frozen_string_literal: true

module UbConferenceCenter
  class Discount
    attr_reader :days, :rate

    def initialize(days:, rate:)
      @days = days
      @rate = rate
    end

    def eligable?(days)
      @days == days
    end
  end
end
