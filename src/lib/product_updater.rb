class ProductUpdater
    def initialize(stream_reader, api_client)
        @stream_reader = stream_reader
        @api = api_client
    end

    def run
        @stream_reader.stream do |product|
            sku = product.sku
            get_response = @api.get_product(sku)

            case get_response.code.to_i
            when 200
                response = @api.update_product(product)
                puts "Updated #{sku}"
            when 404
                response = @api.create_product(product)
                puts "Created #{sku}"
            else
                puts "Error checking #{sku}: #{get_response} #{get_response.body}"
            end
        end
    end
end
