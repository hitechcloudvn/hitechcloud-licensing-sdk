# frozen_string_literal: true

# Credentials come from HITECHCLOUD_LICENSING_KEY / HITECHCLOUD_LICENSING_SECRET.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/licensing"

client = HiTechCloudLicensing::Client.new
begin
  puts client.products.list_products.inspect
rescue HiTechCloudLicensing::Error => e
  warn "#{e.class}: #{e.message}"
end
