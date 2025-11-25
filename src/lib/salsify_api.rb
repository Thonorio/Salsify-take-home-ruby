require 'net/http'
require 'uri'
require 'json'
require_relative 'retryable'

class SalsifyAPI
    include Retryable

    def initialize(api_key, base_url)
        @api_key = api_key
        @base_url = base_url
    end

    def get_product(sku)
        protect_api_call("GET product #{sku}") do
            url = URI.join("#{@base_url}#{sku}")
            req = Net::HTTP::Get.new(url)
            set_headers(req)

            send_request(url, req)
        end
    end

    def create_product(product)
        protect_api_call("Create product") do
            url = URI(@base_url)

            req = Net::HTTP::Post.new(url)
            set_headers(req)
            req.body = product.to_json

            send_request(url, req)
        end
    end

    def update_product(product)
        sku = product.sku
        
        protect_api_call("Update product #{sku}") do
            url = URI.join("#{@base_url}#{sku}")

            req = Net::HTTP::Put.new(url)
            set_headers(req)
            req.body = product.to_json

            send_request(url, req)
        end
    end

    def delete_product(sku)
        protect_api_call("Update product #{sku}") do
            url = URI.join("#{@base_url}#{sku}")

            req = Net::HTTP::Delete.new(url)
            set_headers(req)

            send_request(url, req)
        end
    end

    private

    def set_headers(req)
        req["Authorization"] = "Bearer #{@api_key}"
        req["Content-Type"] = "application/json"
    end

    def send_request(url, req)
        with_retries(3, 1) do
            Net::HTTP.start(url.host, url.port, use_ssl: url.scheme == "https") do |http|
                response = http.request(req)
                return response
            end   
        end
    end

    def protect_api_call(description)
        begin
            yield
        rescue Net::OpenTimeout, Net::ReadTimeout => e
            puts "Timeout during #{description}: #{e.class} #{e.message}"
            raise
        rescue SocketError => e
            puts "Network failure during #{description}: #{e.message}"
            raise
        rescue => e
            puts "Unexpected API error during #{description}: #{e.message}"
            raise
        end
    end
end
