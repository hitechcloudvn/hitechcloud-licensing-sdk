# hitechcloud-licensing (Ruby)

Official Ruby SDK for HiTechCloud Licensing (ELMS). Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-licensing", git: "https://github.com/hitechcloudvn/hitechcloud-licensing-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/licensing"

client = HiTechCloudLicensing::Client.new # reads HITECHCLOUD_LICENSING_URL, HITECHCLOUD_LICENSING_KEY, HITECHCLOUD_LICENSING_SECRET
```

Errors inherit from `HiTechCloudLicensing::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
