source "https://rubygems.org"

# Specify your gem's dependencies in cbuilder.gemspec (model_driven_api, thecore_ui_rails_admin).
gemspec

# Test suite: a dummy app (test/dummy) on PostgreSQL only, never SQLite. The gemspec declares no
# Rails dependency (host apps bring it), so the suite pins the Rails line it is tested against:
# Rails 8.1, like every release/3 host.
gem "rails", "~> 8.1", ">= 8.1.4.1"
gem "pg", "~> 1.1"
gem "puma"
gem "sprockets-rails"
# Rails' test runner breaks on minitest 6.
gem "minitest", "~> 5.25"
# JUnit XML report in CI (test/support/junit_report.rb, only when JUNIT_REPORT_DIR is set).
gem "minitest-reporters", "~> 1.8"

# Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
gem "rubocop-rails-omakase", require: false
