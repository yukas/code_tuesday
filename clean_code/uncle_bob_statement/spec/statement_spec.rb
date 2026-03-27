# frozen_string_literal: true

require_relative "../lib/statement"

RSpec.describe UbConferenceCenter::Statement do
  let(:customer_name) { "John Doe" }
  let(:statement) { described_class.new(customer_name) }

  describe "#initialize" do
    it "sets the customer name" do
      expect(statement.customer_name).to eq(customer_name)
    end

    it "initializes subtotal to 0" do
      expect(statement.totals.subtotal).to eq(0)
    end

    it "initializes tax to 0" do
      expect(statement.totals.tax).to eq(0)
    end

    it "initializes items as empty array" do
      expect(statement.items).to be_empty
    end
  end

  describe "#rent" do
    context "with small room" do
      it "calculates price without discount" do
        statement.rent(UbConferenceCenter::CatalogItem.small_room, 3)
        expect(statement.totals.subtotal).to eq(300) # 100 * 3
        expect(statement.totals.tax).to eq(15) # 300 * 0.05
      end

      it "applies discount for 5 days" do
        statement.rent(UbConferenceCenter::CatalogItem.small_room, 5)
        expect(statement.totals.subtotal).to eq(450) # (100 * 5 * 0.9).round
        expect(statement.totals.tax).to eq(23) # 450 * 0.05
      end
    end

    context "with large room" do
      it "calculates price without discount" do
        statement.rent(UbConferenceCenter::CatalogItem.large_room, 2)
        expect(statement.totals.subtotal).to eq(300) # 150 * 2
        expect(statement.totals.tax).to eq(15) # 300 * 0.05
      end

      it "applies discount for 5 days" do
        statement.rent(UbConferenceCenter::CatalogItem.large_room, 5)
        expect(statement.totals.subtotal).to eq(675) # (150 * 5 * 0.9).round
        expect(statement.totals.tax).to eq(34) # 675 * 0.05
      end
    end

    context "with projector" do
      it "calculates price and tax" do
        statement.rent(UbConferenceCenter::CatalogItem.projector, 4)
        expect(statement.totals.subtotal).to eq(200) # 50 * 4
        expect(statement.totals.tax).to eq(10) # 200 * 0.05
      end

      it "no discount even for 5 days" do
        statement.rent(UbConferenceCenter::CatalogItem.projector, 5)
        expect(statement.totals.subtotal).to eq(250) # 50 * 5, no discount
        expect(statement.totals.tax).to eq(13) # 250 * 0.05
      end
    end

    context "with coffee" do
      it "calculates price with no tax" do
        statement.rent(UbConferenceCenter::CatalogItem.coffee, 3)
        expect(statement.totals.subtotal).to eq(30) # 10 * 3
        expect(statement.totals.tax).to eq(0)
      end
    end

    context "with cookies" do
      it "calculates price with no tax" do
        statement.rent(UbConferenceCenter::CatalogItem.cookies, 2)
        expect(statement.totals.subtotal).to eq(30) # 15 * 2
        expect(statement.totals.tax).to eq(0)
      end
    end

    it "adds item to items list" do
      statement.rent(UbConferenceCenter::CatalogItem.small_room, 3)
      items = statement.items
      expect(items.size).to eq(1)
      item = items.first
      expect(item.type).to eq(:small_room)
      expect(item.days).to eq(3)
      expect(item.unit_price).to eq(100)
      expect(item.price).to eq(300)
      expect(item.tax).to eq(15)
    end

    it "accumulates totals for multiple items" do
      statement.rent(UbConferenceCenter::CatalogItem.small_room, 2)
      statement.rent(UbConferenceCenter::CatalogItem.coffee, 1)
      expect(statement.totals.subtotal).to eq(210) # 200 + 10
      expect(statement.totals.tax).to eq(10) # 200 * 0.05
    end
  end

  describe "#items" do
    it "returns rented items" do
      statement.rent(UbConferenceCenter::CatalogItem.small_room, 1)
      items = statement.items
      expect(items.size).to eq(1)
      expect(items.first.type).to eq(:small_room)
    end

    context "free cookies" do
      it "adds free cookies when large room for 5 days and coffee for 5 days" do
        statement.rent(UbConferenceCenter::CatalogItem.large_room, 5)
        statement.rent(UbConferenceCenter::CatalogItem.coffee, 5)
        items = statement.items
        expect(items.size).to eq(3) # large room, coffee, cookies
        cookie_item = items.find { |i| i.type == :cookies }
        expect(cookie_item.days).to eq(5)
        expect(cookie_item.unit_price).to eq(0)
        expect(cookie_item.price).to eq(0)
        expect(cookie_item.tax).to eq(0)
      end

      it "does not add free cookies if large room not for 5 days" do
        statement.rent(UbConferenceCenter::CatalogItem.large_room, 4)
        statement.rent(UbConferenceCenter::CatalogItem.coffee, 5)
        items = statement.items
        expect(items.size).to eq(2)
        expect(items.map(&:type)).not_to include(:cookies)
      end

      it "does not add free cookies if coffee not for 5 days" do
        statement.rent(UbConferenceCenter::CatalogItem.large_room, 5)
        statement.rent(UbConferenceCenter::CatalogItem.coffee, 4)
        items = statement.items
        expect(items.size).to eq(2)
        expect(items.map(&:type)).not_to include(:cookies)
      end

      it "does not add free cookies if no large room" do
        statement.rent(UbConferenceCenter::CatalogItem.small_room, 5)
        statement.rent(UbConferenceCenter::CatalogItem.coffee, 5)
        items = statement.items
        expect(items.size).to eq(2)
        expect(items.map(&:type)).not_to include(:cookies)
      end
    end

    it "returns copies of items" do
      statement.rent(UbConferenceCenter::CatalogItem.small_room, 1)
      items = statement.items
      original_item = items.first
      original_item.price = 999 # try to modify
      # Should not affect internal state
      expect(statement.totals.subtotal).to eq(100)
    end
  end

  describe "#totals" do
    it "returns Totals struct with subtotal and tax" do
      statement.rent(UbConferenceCenter::CatalogItem.small_room, 1)
      totals = statement.totals
      expect(totals).to be_a(UbConferenceCenter::Totals)
      expect(totals.subtotal).to eq(100)
      expect(totals.tax).to eq(5)
    end
  end
end
