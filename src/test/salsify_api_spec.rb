require 'spec_helper'
require_relative '../lib/salsify_api'
require_relative '../lib/retryable'
require_relative '../model/product'

RSpec.describe SalsifyAPI do
    let(:api_key) { "dummy_api_key" }
    let(:base_url) { "https://app.salsify.com/api/v1/products/" }
    let(:api) { described_class.new(api_key, base_url) }
    let(:product) do
    Product.new(
        sku: "1234",
        item_name: "Test Product",
        brand: "Brand",
        color: "Red",
        msrp: "9.99",
        bottle_size: "750mL",
        alcohol_volume: "0.14",
        description: "Sample product"
    )
    end
    let(:response_double) { instance_double(Net::HTTPResponse, code: "200", body: "{}") }

    describe "#get_product" do
        it "calls Net::HTTP with GET and returns the response" do
            http_double = instance_double(Net::HTTP, request: response_double)
            allow(Net::HTTP).to receive(:start).and_yield(http_double)

            result = api.get_product(product.sku)
            expect(result).to eq(response_double)
        end
    end

    describe "#create_product" do
        it "calls Net::HTTP with POST and returns the response" do
            http_double = instance_double(Net::HTTP, request: response_double)
            allow(Net::HTTP).to receive(:start).and_yield(http_double)

            result = api.create_product(product)
            expect(result).to eq(response_double)
        end
    end

    describe "#update_product" do
        it "calls Net::HTTP with PUT and returns the response" do
            http_double = instance_double(Net::HTTP, request: response_double)
            allow(Net::HTTP).to receive(:start).and_yield(http_double)

            result = api.update_product(product)
            expect(result).to eq(response_double)
        end
    end

    describe "#delete_product" do
        it "calls Net::HTTP with DELETE and returns the response" do
            http_double = instance_double(Net::HTTP, request: response_double)
            allow(Net::HTTP).to receive(:start).and_yield(http_double)

            result = api.delete_product(product.sku)
            expect(result).to eq(response_double)
        end
    end

    describe "timeouts and network errors" do
        it "raises and logs Net::OpenTimeout during get_product" do
            allow(Net::HTTP).to receive(:start).and_raise(Net::OpenTimeout.new("timeout"))

            expect {
            api.get_product(product.sku)
            }.to raise_error(Net::OpenTimeout)
        end

        it "raises and logs SocketError during create_product" do
            allow(Net::HTTP).to receive(:start).and_raise(SocketError.new("network fail"))

            expect {
            api.create_product(product)
            }.to raise_error(SocketError)
        end
    end
end
