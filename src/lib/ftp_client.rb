require 'net/ftp'
require_relative 'retryable'

class FTPClient
  include Retryable

  def initialize(host:, username:, password:)
    @host = host
    @username = username
    @password = password
  end

  def download(remote_path, local_path)
    with_retries(5, 2) do
      Net::FTP.open(@host) do |ftp|
        ftp.login(@username, @password)
        ftp.getbinaryfile(remote_path, local_path)
      end
    end
  end
end
