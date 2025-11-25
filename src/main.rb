require_relative "lib/ftp_client"
require_relative "lib/product_stream_reader"
require_relative "lib/salsify_api"
require_relative "lib/product_updater"
require_relative "lib/builder/ftp_client_builder"

PRODUCT_FILE = ENV.fetch("PRODUCT_FILE", "/products.xml")
STORAGE_LOCATION = ENV.fetch("STORAGE_LOCATION", "storage/products.xml")
API_KEY = ENV.fetch("SALSIFY_API_KEY")
PRODUCTS_API = ENV.fetch("PRODUCTS_API")

puts "Downloading products.xml..."

FTPClientBuilder.new
        .host(ENV.fetch("FTP_HOST", "ftp.salsify.com"))
        .username(ENV.fetch("FTP_USER"))
        .password(ENV.fetch("FTP_PASSWORD"))
        .build
        .download(PRODUCT_FILE, STORAGE_LOCATION)

reader = ProductStreamReader.new(STORAGE_LOCATION)
api = SalsifyAPI.new(API_KEY, PRODUCTS_API)

updater = ProductUpdater.new(reader, api)
updater.run

puts "Done!"
