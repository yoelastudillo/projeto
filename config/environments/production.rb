require "active_support/core_ext/integer/time"

Rails.application.configure do
  config.enable_reloading = false
  config.eager_load = true
  config.consider_all_requests_local = false

  config.action_controller.perform_caching = true
  config.public_file_server.headers = {
    "cache-control" => "public, max-age=#{1.year.to_i}"
  }

  # ✅ STORAGE (simple)
  config.active_storage.service = :local

  # ✅ LOGS
  config.log_tags = [ :request_id ]
  config.logger = ActiveSupport::TaggedLogging.logger(STDOUT)
  config.log_level = ENV.fetch("RAILS_LOG_LEVEL", "info")

  # ✅ CACHE SIMPLE (NO solid_cache)
  config.cache_store = :memory_store

  # ✅ JOBS SIMPLE (NO workers externos)
  config.active_job.queue_adapter = :async

  # ❌ NO usar solid_queue / solid_cache / solid_cable

  # mailer (no rompe nada)
  config.action_mailer.default_url_options = {
    host: ENV.fetch("APP_HOST", "example.com")
  }

  config.i18n.fallbacks = true
  config.active_record.dump_schema_after_migration = false
end
