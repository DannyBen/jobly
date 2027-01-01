require 'stringio'
require 'http'

class StringIO
  def wait_readable(*)
    # simplecov:disable
    true
    # simplecov:enable
  end

  def ioctl(*)
    80
  end
end

module SpecMixin
  def mock_server_url
    "http://127.0.0.1:#{ENV.fetch('JOBLY_MOCK_PORT', 3000)}"
  end

  def require_mock_server!
    response = HTTP.get("#{mock_server_url}/")
    raise "Please start the mock server (got #{response.code} #{response.reason})" unless response.status.ok?

    response = response.parse
    raise "Unexpected response from #{mock_server_url}" unless response['mockserver'] == 'online'
  rescue HTTP::ConnectionError
    # simplecov:disable
    raise 'Please start the mock server'
    # simplecov:enable
  end
end
