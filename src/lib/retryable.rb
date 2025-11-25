module Retryable
  def with_retries(max_attempts = 3, delay = 1)
    attempts = 0

    begin
      attempts += 1
      yield
    rescue => e
      if attempts < max_attempts
        puts "Error: #{e.message}. Retrying (#{attempts}/#{max_attempts})..."
        sleep(delay)
        retry
      else
        puts "Failed after #{max_attempts} attempts: #{e.message}"
        raise
      end
    end
  end
end