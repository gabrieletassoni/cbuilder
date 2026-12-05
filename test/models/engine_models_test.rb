require "test_helper"

# Guards for framework upgrades (Rails 8.1) and schema changes: the engine's migrations build the
# schema on PostgreSQL, the whole app eager loads (as production does), and every engine model
# maps to a table whose associations resolve to existing classes.
class EngineModelsTest < ActiveSupport::TestCase
  ENGINE_MODELS = Dir[Cbuilder::Engine.root.join("app/models/*.rb")].map { |f| File.basename(f, ".rb").camelize }

  test "the whole application, engine included, eager loads" do
    assert_nothing_raised { Rails.application.eager_load! }
  end

  test "every engine model has its table" do
    ENGINE_MODELS.each do |name|
      assert name.constantize.table_exists?, "#{name} has no table"
    end
  end

  test "every engine model association resolves" do
    ENGINE_MODELS.each do |name|
      name.constantize.reflect_on_all_associations.each do |assoc|
        next if assoc.polymorphic?

        begin
          assoc.klass
        rescue NameError => e
          flunk "#{name}##{assoc.name}: #{e.message}"
        end
        # Thecore gives every model Active Storage and Action Text associations, whose tables the
        # host installs: only this engine's own associations are checked against the schema.
        next if assoc.through_reflection? || assoc.klass.name.start_with?("ActiveStorage::", "ActionText::")

        if assoc.macro == :has_and_belongs_to_many
          table = assoc.join_table
          columns = ActiveRecord::Base.connection.columns(table).map(&:name)
          keys = [ assoc.foreign_key, assoc.association_foreign_key ].map(&:to_s)
        else
          table = (assoc.belongs_to? ? name.constantize : assoc.klass).table_name
          columns = ActiveRecord::Base.connection.columns(table).map(&:name)
          keys = [ assoc.foreign_key.to_s ]
        end
        keys.each { |key| assert_includes columns, key, "#{name}##{assoc.name}: #{table}.#{key} is missing" }
      end
    end
  end

  # config/initializers/after_initialize.rb hides the timestamps of every model in RailsAdmin.
  test "RailsAdmin hides the timestamps of engine models" do
    field_names = RailsAdmin::Config.model("Army").fields.select(&:visible?).map(&:name)

    assert_includes field_names, :name
    assert_not_includes field_names, :created_at
    assert_not_includes field_names, :updated_at
  end
end
