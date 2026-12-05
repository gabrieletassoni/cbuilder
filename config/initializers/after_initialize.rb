Rails.application.configure do
  config.after_initialize do
    # Hide all the created_at and updated_at fields from RailsAdmin.
    # The check runs in a deferred model block, evaluated when RailsAdmin first uses the model's
    # configuration: reading the fields here, inside RailsAdmin.config, resolves associations while
    # RailsAdmin suppresses constant loading, which on Rails 8.1 aborts the boot with
    # "Action::ActiveStorage::Attachment does not refer to class/module" (TypeError).
    RailsAdmin.config do |config|
      config.models_pool.each do |model_name|
        config.model model_name do
          field_names = fields.map(&:name)
          exclude_fields :created_at, :updated_at if field_names.include?(:created_at) && field_names.include?(:updated_at)
        end
      end
    end
    # For example, it can be used to load a root action defined in lib, for example:
    # require 'root_actions/tcp_debug'
    User.send(:include, ConcernUsers)
  end
end
