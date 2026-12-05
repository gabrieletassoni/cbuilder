# Configure Rails Environment
ENV["RAILS_ENV"] = "test"

require_relative "dummy/config/environment"
# The dummy app has no migrations of its own: build the test database (PostgreSQL) from the
# migrations every engine appends to the app's db/migrate paths (the Thecore ATOMs and this gem,
# config/initializers/add_to_db_migration.rb), as a host app does.
ActiveRecord::Migrator.migrations_paths = Rails.application.paths["db/migrate"].to_a
ActiveRecord::Tasks::DatabaseTasks.migrate
require "rails/test_help"
require_relative "support/junit_report"

class ActiveSupport::TestCase
  self.file_fixture_path = File.expand_path("fixtures/files", __dir__)
end
