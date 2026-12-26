# Sphericon Ruby SDK

A Ruby client of Sphericon's external API (`/api`), generated from its OpenAPI document with Kiota.
It needs Ruby 3.3 or later.

Generated from Sphericon v0.21.0.

## Install

The gem is not on RubyGems yet; in your application's Gemfile, take it from GitHub and run
`bundle install`:

```ruby
gem "sphericon", git: "https://github.com/getsphericon/sphericon-sdk-ruby.git"
```

Add `tag:` with a [release](https://github.com/getsphericon/sphericon-sdk-ruby/releases)'s tag to
pin it.

## Connect

Create an API token in the workspace's **Settings → API access** and keep it on the server. Call
`resume` to execute a request and read the typed response:

```ruby
require "sphericon"

client = Sphericon.connect(ENV.fetch("SPHERICON_API_TOKEN"))
token = client.me.get.resume
puts token.name
```

The client calls `https://api.sphericon.app`. **If you host Sphericon yourself, give it your
instance's HTTPS API URL**: `/api` on the app's address, or the root of the API's own host if it has
one. Without it your requests, with the data in them, go to `api.sphericon.app`:

```ruby
client = Sphericon.connect(token, api_url: "https://crm.example.com/api")
```

Every request carries `Sphericon-Version`, the API version the client was generated against, so an
instance that upgrades does not change what your server is answered.

## Develop

`mise install` brings the tools, `mise run test` runs the checks and `mise run generate` writes
`lib/sphericon/generated/` again. An operation or a type that is wrong is reported to
[Sphericon](https://github.com/getsphericon/sphericon/issues), whose contract the client is
generated from.