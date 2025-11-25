require 'rspec'
require_relative '../lib/ftp_client'

RSpec.describe FTPClient do
  let(:host) { "ftp.example.com" }
  let(:username) { "user" }
  let(:password) { "pass" }
  let(:remote_path) { "/remote/file.xml" }
  let(:local_path) { "local/file.xml" }

  subject { described_class.new(host: host, username: username, password: password) }

  let(:ftp_double) { instance_double(Net::FTP) }

  before do
    allow(Net::FTP).to receive(:open).with(host).and_yield(ftp_double)
  end

  it "logs in with correct credentials" do
    expect(ftp_double).to receive(:login).with(username, password)
    allow(ftp_double).to receive(:getbinaryfile)
    subject.download(remote_path, local_path)
  end

  it "retries on failure" do
    attempts = 0
    allow(ftp_double).to receive(:login) do
      attempts += 1
      raise StandardError, "Network error" if attempts < 3
    end
    allow(ftp_double).to receive(:getbinaryfile)

    expect {
      subject.download(remote_path, local_path)
    }.not_to raise_error

    expect(attempts).to eq(3)
  end
end
