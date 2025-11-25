require 'nokogiri'
require_relative "../model/product"

class ProductStreamReader
  def initialize(file_path)
    @file_path = file_path
  end

  def stream
    reader = Nokogiri::XML::Reader(File.open(@file_path))

    reader.each do |node|
      next unless node.name == "product" &&
                  node.node_type == Nokogiri::XML::Reader::TYPE_ELEMENT

      begin
        xml = Nokogiri::XML(node.outer_xml)
        product_node = xml.at_xpath("//product")
        next unless product_node

        yield parse_product(product_node)
      rescue => e
        puts "Skipping malformed product entry: #{e.message}"
      end
    end
  end

  private 
  
  def parse_product(node)
    sku = node["SKU"]
    item_name = node["Item_Name"]

    if sku.nil? || item_name.nil?
      raise StandardError, "Missing required attributes SKU or Item_Name"
    end

    Product.new(
      sku: sku,
      item_name: item_name,
      brand: node.at_xpath("Brand")&.text,
      color: node.at_xpath("Color")&.text,
      msrp: node.at_xpath("MSRP")&.text,
      bottle_size: node.at_xpath("Bottle_Size")&.text,
      alcohol_volume: node.at_xpath("Alcohol_Volume")&.text,
      description: node.at_xpath("Description")&.text
    )
  end
end
