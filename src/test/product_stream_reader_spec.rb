require 'rspec'
require 'nokogiri'
require_relative '../lib/product_stream_reader'
require_relative '../model/product'

RSpec.describe ProductStreamReader do
    let(:valid_xml) do
    <<~XML
        <products>
        <product Item_Name="Test Wine" SKU="12345">
            <Brand>Test Brand</Brand>
            <Color>Red</Color>
            <MSRP>9.99</MSRP>
            <Bottle_Size>750mL</Bottle_Size>
            <Alcohol_Volume>0.12</Alcohol_Volume>
            <Description>Test description</Description>
        </product>
        </products>
    XML
    end

    let(:malformed_xml) do
    <<~XML
        <products>
        <product> <!-- missing SKU attribute -->
            <Brand>Broken Brand</Brand>
        </product>
        </products>
    XML
    end

    let(:file_path) { 'spec/tmp_products.xml' }

    after do
        File.delete(file_path) if File.exist?(file_path)
    end

    context 'with valid XML' do
        it 'yields a Product object with correct attributes' do
            File.write(file_path, valid_xml)

            reader = ProductStreamReader.new(file_path)
            products = []

            reader.stream do |product|
            products << product
            end

            expect(products.size).to eq(1)
            p = products.first
            expect(p).to be_a(Product)
            expect(p.sku).to eq('12345')
            expect(p.item_name).to eq('Test Wine')
            expect(p.brand).to eq('Test Brand')
            expect(p.color).to eq('Red')
            expect(p.msrp).to eq('9.99')
            expect(p.bottle_size).to eq('750mL')
            expect(p.alcohol_volume).to eq('0.12')
            expect(p.description).to eq('Test description')
        end
    end

    context 'with malformed XML' do
        it 'skips product entries with missing required attributes' do
            File.write(file_path, malformed_xml)

            reader = ProductStreamReader.new(file_path)
            products = []

            # Capture stdout to check skipping message
            expect {
            reader.stream do |product|
                products << product
            end
            }.to output(/Skipping malformed product entry/).to_stdout

            expect(products).to be_empty
        end
    end

    context 'with mixed valid and malformed products' do
        it 'yields valid products and skips malformed ones' do
            mixed_xml = <<~XML
            <products>
                <product Item_Name="Good Wine" SKU="111">
                <Brand>Brand A</Brand>
                </product>
                <product>
                <Brand>Broken Brand</Brand>
                </product>
            </products>
            XML

            File.write(file_path, mixed_xml)
            reader = ProductStreamReader.new(file_path)
            products = []

            expect {
            reader.stream { |p| products << p }
            }.to output(/Skipping malformed product entry/).to_stdout

            expect(products.size).to eq(1)
            expect(products.first.sku).to eq('111')
        end
    end
end
