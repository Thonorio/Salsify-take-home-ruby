class FTPClientBuilder
  def initialize
    @config = {}
  end

  def host(value)
    @config[:host] = value
    self
  end

  def username(value)
    @config[:username] = value
    self
  end

  def password(value)
    @config[:password] = value
    self
  end

  def build
    FTPClient.new(**@config)
  end
end
