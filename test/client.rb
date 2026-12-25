# frozen_string_literal: true

# What a client sends: the address, the token, the API version and a field cleared with null.
require "json"
require "socket"
require "sphericon"

def expect(got, want)
  raise "got #{got.inspect}, want #{want.inspect}" unless got == want
end

def called(client)
  client.me.to_get_request_information.uri.to_s
end

# request_of answers one HTTP request with {} and returns its first line, headers and body.
def request_of
  server = TCPServer.new("localhost", 0)
  answered = Thread.new do
    socket = server.accept
    line = socket.gets.chomp
    headers = {}
    while (header = socket.gets.chomp) != ""
      name, value = header.split(": ", 2)
      headers[name.downcase] = value
    end
    body = socket.read(headers.fetch("content-length").to_i)
    socket.write "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: 2\r\nConnection: close\r\n\r\n{}"
    socket.close
    [line, headers, body]
  end
  yield "http://localhost:#{server.addr[1]}/api"
  answered.value
end

expect called(Sphericon.connect("token")), "https://api.sphericon.app/me"
expect called(Sphericon.connect("token", api_url: "https://crm.example.com/api/")), "https://crm.example.com/api/me"

line, headers, body = request_of do |api_url|
  change = Sphericon::Generated::Models::UpdateContactInput.new
  change.first_name = nil
  Sphericon.connect("token", api_url: api_url).contacts.by_contact_id("101").patch(change).resume
end
expect line, "PATCH /api/contacts/101 HTTP/1.1"
expect headers["authorization"], "Bearer token"
expect headers["sphericon-version"], Sphericon::Generated::Models::ApiVersion.values.last
expect JSON.parse(body), { "firstName" => nil }
