class Product
    attr_accessor :sku, :item_name, :brand, :color,
                :msrp, :bottle_size, :alcohol_volume, :description

    def initialize(sku:, item_name:, brand: nil, color: nil, msrp: nil,
                    bottle_size: nil, alcohol_volume: nil, description: nil)
        @sku = sku
        @item_name = item_name
        @brand = brand
        @color = color
        @msrp = msrp
        @bottle_size = bottle_size
        @alcohol_volume = alcohol_volume
        @description = description
    end

    def to_hash
    {
        "SKU"             => sku,
        "Item Name"       => item_name,
        "Brand"           => brand,
        "Color"           => color,
        "MSRP"            => msrp,
        "Bottle Size"     => bottle_size,
        "Alcohol Volume"  => alcohol_volume,
        "Description"     => description
    }
    end

    def to_json(*_args)
        to_hash.to_json
    end

    def to_s
        <<~STR
        SKU: #{sku}
        Item Name: #{item_name}
        Brand: #{brand}
        Color: #{color}
        MSRP: #{msrp}
        Bottle Size: #{bottle_size}
        Alcohol Volume: #{alcohol_volume}
        Description: #{description}
        STR
    end
end
