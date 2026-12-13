# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.2].define(version: 2026_12_13_200000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "access_token_details", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "access_token_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "freefeed_user_info", default: {}, null: false
    t.jsonb "managed_groups", default: [], null: false
    t.index ["access_token_id"], name: "index_access_token_details_on_access_token_id", unique: true
  end

  create_table "access_tokens", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "encrypted_token"
    t.string "host", null: false
    t.datetime "last_used_at"
    t.string "name", null: false
    t.string "owner"
    t.integer "state", default: 0, null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.string "freefeed_user_id"
    t.string "scopes", default: [], null: false, array: true
    t.index ["freefeed_user_id"], name: "index_access_tokens_on_freefeed_user_id"
    t.index ["user_id", "name"], name: "index_access_tokens_on_user_id_and_name", unique: true
  end

  create_table "ai_credentials", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "user_id", null: false
    t.string "provider", null: false
    t.string "display_name", null: false
    t.jsonb "credential_data", default: {}, null: false
    t.datetime "last_validated_at"
    t.text "last_error"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "active", default: false, null: false
    t.string "default_model"
    t.index ["user_id", "active"], name: "index_ai_credentials_on_user_id_and_active"
    t.index ["user_id", "provider", "display_name"], name: "index_ai_credentials_on_user_id_and_provider_and_display_name", unique: true
  end

  create_table "event_references", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "event_id", null: false
    t.string "reference_type", null: false
    t.uuid "reference_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id", "reference_type", "reference_id"], name: "index_event_references_on_event_and_reference", unique: true
    t.index ["reference_type", "reference_id"], name: "index_event_references_on_reference"
  end

  create_table "events", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at"
    t.integer "level", default: 1, null: false
    t.text "message", default: "", null: false
    t.jsonb "metadata", default: {}, null: false
    t.uuid "subject_id"
    t.string "subject_type"
    t.string "type", null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id"
    t.index ["created_at", "id"], name: "index_events_on_created_at_and_id"
    t.index ["expires_at"], name: "index_events_on_expires_at", where: "(expires_at IS NOT NULL)"
    t.index ["level", "created_at"], name: "index_events_on_level_and_created_at"
    t.index ["subject_type", "subject_id"], name: "index_events_on_subject_type_and_subject_id"
    t.index ["type", "created_at"], name: "index_events_on_type_and_created_at"
    t.index ["user_id"], name: "index_events_on_user_id"
  end

  create_table "feed_entries", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.uuid "feed_id", null: false
    t.datetime "published_at"
    t.jsonb "raw_data"
    t.integer "status", default: 0
    t.string "uid", null: false
    t.datetime "updated_at", null: false
    t.index ["feed_id", "uid"], name: "index_feed_entries_on_feed_id_and_uid", unique: true
  end

  create_table "feed_entry_uids", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.uuid "feed_id", null: false
    t.datetime "imported_at", null: false
    t.string "uid", null: false
    t.datetime "updated_at", null: false
    t.index ["feed_id", "uid"], name: "index_feed_entry_uids_on_feed_id_and_uid", unique: true
    t.index ["imported_at"], name: "index_feed_entry_uids_on_imported_at"
  end

  create_table "feed_identifications", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.jsonb "candidates", default: [], null: false
    t.datetime "created_at", null: false
    t.datetime "started_at"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.string "input", null: false
    t.uuid "user_id", null: false
    t.uuid "run_id"
    t.string "configuration_digest"
    t.index ["user_id", "input"], name: "index_feed_identifications_on_user_id_and_input", unique: true
  end

  create_table "feed_metrics", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date", null: false
    t.uuid "feed_id", null: false
    t.integer "invalid_posts_count", default: 0, null: false
    t.integer "posts_count", default: 0, null: false
    t.datetime "updated_at", null: false
    t.integer "published_posts_count", default: 0, null: false
    t.index ["date"], name: "index_feed_metrics_on_date"
    t.index ["feed_id", "date"], name: "index_feed_metrics_on_feed_id_and_date", unique: true
    t.check_constraint "invalid_posts_count >= 0", name: "feed_metrics_invalid_posts_count_non_negative"
    t.check_constraint "posts_count >= 0", name: "feed_metrics_posts_count_non_negative"
    t.check_constraint "published_posts_count >= 0", name: "feed_metrics_published_posts_count_non_negative"
  end

  create_table "feed_previews", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.jsonb "data"
    t.string "feed_profile_key"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.jsonb "params", default: {}, null: false
    t.string "params_digest", null: false
    t.datetime "ready_at"
    t.uuid "run_id"
    t.uuid "ai_credential_id"
    t.string "ai_model"
    t.uuid "search_credential_id"
    t.uuid "feed_id"
    t.index ["feed_id"], name: "index_feed_previews_on_feed_id"
    t.index ["search_credential_id"], name: "index_feed_previews_on_search_credential_id"
    t.index ["status"], name: "index_feed_previews_on_status"
    t.index ["updated_at"], name: "index_feed_previews_on_updated_at"
    t.index ["user_id", "feed_profile_key", "params_digest"], name: "index_feed_previews_on_owner_profile_digest", unique: true
  end

  create_table "feed_schedules", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.uuid "feed_id", null: false
    t.datetime "last_run_at"
    t.datetime "next_run_at"
    t.datetime "updated_at", null: false
    t.index ["feed_id"], name: "index_feed_schedules_on_feed_id", unique: true
  end

  create_table "feeds", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "access_token_id"
    t.datetime "created_at", null: false
    t.string "cron_expression"
    t.integer "refresh_interval"
    t.string "description", default: "", null: false
    t.string "feed_profile_key"
    t.datetime "import_after"
    t.string "name"
    t.jsonb "params", default: {}, null: false
    t.integer "state", default: 0, null: false
    t.string "target_group", limit: 80
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.uuid "ai_credential_id"
    t.integer "consecutive_failures", default: 0, null: false
    t.boolean "images_only", default: false, null: false
    t.integer "imported_posts_count", default: 0, null: false
    t.integer "published_posts_count", default: 0, null: false
    t.string "ai_model"
    t.uuid "search_credential_id"
    t.integer "subscribers_count"
    t.datetime "subscribers_count_updated_at"
    t.datetime "last_successful_refresh_at"
    t.datetime "most_recent_post_at"
    t.index ["access_token_id"], name: "index_feeds_on_access_token_id"
    t.index ["ai_credential_id"], name: "index_feeds_on_ai_credential_id"
    t.index ["search_credential_id"], name: "index_feeds_on_search_credential_id"
    t.index ["user_id"], name: "index_feeds_on_user_id"
    t.check_constraint "refresh_interval > 0", name: "feeds_refresh_interval_positive"
  end

  create_table "invites", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.uuid "created_by_user_id", null: false
    t.uuid "invited_user_id"
    t.datetime "updated_at", null: false
    t.index ["created_by_user_id"], name: "index_invites_on_created_by_user_id"
    t.index ["invited_user_id"], name: "index_invites_on_invited_user_id"
  end

  create_table "job_runs", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "job_class", null: false
    t.string "status", default: "queued", null: false
    t.string "job_id"
    t.datetime "started_at"
    t.datetime "finished_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["job_class", "created_at"], name: "index_job_runs_on_job_class_and_created_at"
    t.index ["job_id"], name: "index_job_runs_on_job_id", unique: true
  end

  create_table "llm_chats", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "ruby_llm_model_id", null: false
    t.uuid "user_id", null: false
    t.uuid "feed_id"
    t.uuid "ai_credential_id"
    t.string "requested_provider", null: false
    t.string "requested_model", null: false
    t.string "profile_key", null: false
    t.integer "purpose", null: false
    t.integer "status", default: 0, null: false
    t.datetime "started_at", null: false
    t.datetime "deadline_at", null: false
    t.datetime "finished_at"
    t.string "error_category"
    t.boolean "cancelled", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "claim_token"
    t.datetime "claimed_until"
    t.index ["ai_credential_id"], name: "index_llm_chats_on_ai_credential_id"
    t.index ["claimed_until"], name: "index_llm_chats_on_claimed_until", where: "(claim_token IS NOT NULL)"
    t.index ["created_at"], name: "index_llm_chats_on_created_at"
    t.index ["deadline_at"], name: "index_llm_chats_on_deadline_at", where: "(status = 0)"
    t.index ["feed_id"], name: "index_llm_chats_on_feed_id"
    t.index ["ruby_llm_model_id"], name: "index_llm_chats_on_ruby_llm_model_id"
    t.index ["user_id"], name: "index_llm_chats_on_user_id"
  end

  create_table "llm_messages", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "llm_chat_id", null: false
    t.string "role", null: false
    t.text "content"
    t.boolean "cache_until_here", default: false, null: false
    t.text "thinking_text"
    t.text "thinking_signature"
    t.jsonb "citations"
    t.jsonb "server_tool_calls"
    t.jsonb "raw_content"
    t.jsonb "raw_reasoning"
    t.string "finish_reason"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "cache_ttl"
    t.string "phase"
    t.text "continuation"
    t.index ["llm_chat_id"], name: "index_llm_messages_on_llm_chat_id"
  end

  create_table "llm_model_refreshes", force: :cascade do |t|
    t.datetime "refreshed_at"
    t.datetime "failed_at"
    t.check_constraint "id = 1", name: "llm_model_refreshes_singleton"
  end

  create_table "operation_runs", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "subject_id", null: false
    t.string "subject_type", null: false
    t.integer "kind", null: false
    t.integer "status", null: false
    t.datetime "started_at"
    t.datetime "deadline_at"
    t.datetime "finished_at"
    t.jsonb "context", default: {}, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["subject_type", "subject_id", "kind"], name: "index_operation_runs_on_active_subject_and_kind", unique: true, where: "(status = ANY (ARRAY[0, 1]))"
    t.index ["subject_type", "subject_id"], name: "index_operation_runs_on_subject"
  end

  create_table "permissions", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["user_id", "name"], name: "index_permissions_on_user_id_and_name", unique: true
  end

  create_table "post_publications", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "post_id", null: false
    t.integer "attachments_processed_count", default: 0, null: false
    t.text "uploaded_attachment_ids", default: [], null: false, array: true
    t.integer "comments_published_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "post_create_started_at"
    t.index ["post_id"], name: "index_post_publications_on_post_id", unique: true
    t.check_constraint "attachments_processed_count >= 0", name: "post_publications_attachments_processed_count_non_negative"
    t.check_constraint "comments_published_count >= 0", name: "post_publications_comments_published_count_non_negative"
  end

  create_table "posts", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.text "attachment_urls", default: [], null: false, array: true
    t.text "comments", default: [], null: false, array: true
    t.text "content", default: "", null: false
    t.datetime "created_at", null: false
    t.uuid "feed_entry_id", null: false
    t.uuid "feed_id", null: false
    t.string "freefeed_post_id"
    t.datetime "published_at", null: false
    t.string "source_url"
    t.integer "status", default: 0, null: false
    t.string "uid", null: false
    t.datetime "updated_at", null: false
    t.text "validation_errors", default: [], null: false, array: true
    t.datetime "reposted_at"
    t.string "freefeed_post_url"
    t.index ["feed_entry_id"], name: "index_posts_on_feed_entry_id"
    t.index ["feed_id", "reposted_at"], name: "index_posts_on_feed_id_and_reposted_at"
    t.index ["feed_id", "status"], name: "index_posts_on_feed_id_and_status"
    t.index ["feed_id", "uid"], name: "index_posts_on_feed_id_and_uid", unique: true
    t.index ["reposted_at"], name: "index_posts_on_reposted_at", order: "DESC NULLS LAST"
    t.index ["status"], name: "index_posts_on_status"
  end

  create_table "rate_limit_buckets", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "key", null: false
    t.jsonb "data", default: {}, null: false
    t.datetime "blocked_until"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_rate_limit_buckets_on_key", unique: true
  end

  create_table "ruby_llm_batches", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "provider_batch_id", null: false
    t.string "provider", null: false
    t.string "status", null: false
    t.string "raw_status"
    t.boolean "completed", default: false, null: false
    t.string "chat_type"
    t.string "batch_protocol"
    t.jsonb "chat_ids", default: []
    t.jsonb "request_counts"
    t.jsonb "reported_cost"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["provider", "provider_batch_id"], name: "index_ruby_llm_batches_on_provider_and_provider_batch_id", unique: true
    t.index ["status"], name: "index_ruby_llm_batches_on_status"
  end

  create_table "ruby_llm_chat_files", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "chat_type", null: false
    t.uuid "chat_id", null: false
    t.string "owner_type"
    t.uuid "owner_id"
    t.string "path", null: false
    t.string "content_type"
    t.bigint "byte_size"
    t.string "digest"
    t.text "text"
    t.string "read_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_type", "chat_id", "path"], name: "index_ruby_llm_chat_files_on_chat_type_and_chat_id_and_path"
    t.index ["owner_type", "owner_id"], name: "index_ruby_llm_chat_files_on_owner"
  end

  create_table "ruby_llm_mcp_credentials", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "owner_type"
    t.uuid "owner_id"
    t.string "key", null: false
    t.text "data"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_ruby_llm_mcp_credentials_on_key", unique: true
    t.index ["owner_type", "owner_id"], name: "index_ruby_llm_mcp_credentials_on_owner"
  end

  create_table "ruby_llm_models", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "model_id", null: false
    t.string "name", null: false
    t.string "provider", null: false
    t.string "family"
    t.datetime "model_created_at"
    t.integer "context_window"
    t.integer "max_output_tokens"
    t.date "knowledge_cutoff"
    t.datetime "unlisted_at"
    t.jsonb "modalities", default: {}
    t.jsonb "capabilities", default: []
    t.jsonb "pricing", default: {}
    t.jsonb "metadata", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["capabilities"], name: "index_ruby_llm_models_on_capabilities", using: :gin
    t.index ["family"], name: "index_ruby_llm_models_on_family"
    t.index ["modalities"], name: "index_ruby_llm_models_on_modalities", using: :gin
    t.index ["provider", "model_id"], name: "index_ruby_llm_models_on_provider_and_model_id", unique: true
    t.index ["provider"], name: "index_ruby_llm_models_on_provider"
  end

  create_table "ruby_llm_provider_files", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "blob_key", null: false
    t.string "provider", null: false
    t.string "account", null: false
    t.text "file_id", null: false
    t.datetime "expires_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["blob_key", "provider", "account"], name: "index_ruby_llm_provider_files_uniqueness", unique: true
  end

  create_table "ruby_llm_queued_messages", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "chat_type", null: false
    t.uuid "chat_id", null: false
    t.string "sender_type"
    t.uuid "sender_id"
    t.text "content"
    t.boolean "steer", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_type", "chat_id"], name: "index_ruby_llm_queued_messages_on_chat"
    t.index ["sender_type", "sender_id"], name: "index_ruby_llm_queued_messages_on_sender"
  end

  create_table "ruby_llm_tool_calls", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "message_type", null: false
    t.uuid "message_id", null: false
    t.string "result_type"
    t.uuid "result_id"
    t.string "tool_call_id", null: false
    t.string "name", null: false
    t.text "thought_signature"
    t.string "approval"
    t.boolean "remote", default: false, null: false
    t.jsonb "arguments", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "mcp_state"
    t.jsonb "mcp_result"
    t.string "provider_call_id"
    t.string "namespace"
    t.datetime "claimed_until"
    t.index ["message_type", "message_id"], name: "index_ruby_llm_tool_calls_on_message_type_and_message_id"
    t.index ["name"], name: "index_ruby_llm_tool_calls_on_name"
    t.index ["result_type", "result_id"], name: "index_ruby_llm_tool_calls_on_result_type_and_result_id"
    t.index ["tool_call_id"], name: "index_ruby_llm_tool_calls_on_tool_call_id", unique: true
  end

  create_table "ruby_llm_usages", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "chat_type"
    t.uuid "chat_id"
    t.string "message_type"
    t.uuid "message_id"
    t.string "operation", null: false
    t.string "provider", null: false
    t.string "model", null: false
    t.string "status", null: false
    t.integer "input_tokens"
    t.integer "output_tokens"
    t.integer "cache_read_tokens"
    t.integer "cache_write_tokens"
    t.integer "thinking_tokens"
    t.decimal "input_cost", precision: 16, scale: 10
    t.decimal "output_cost", precision: 16, scale: 10
    t.decimal "cache_read_cost", precision: 16, scale: 10
    t.decimal "cache_write_cost", precision: 16, scale: 10
    t.decimal "thinking_cost", precision: 16, scale: 10
    t.decimal "total_cost", precision: 16, scale: 10
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "server_tool_use"
    t.string "owner_type"
    t.uuid "owner_id"
    t.decimal "web_search_cost", precision: 16, scale: 10, default: "0.0"
    t.string "workflow_id"
    t.string "workflow_name"
    t.string "workflow_step_id"
    t.string "workflow_step_name"
    t.integer "characters"
    t.integer "search_units"
    t.decimal "audio_seconds", precision: 16, scale: 6
    t.decimal "characters_cost", precision: 16, scale: 10
    t.decimal "audio_seconds_cost", precision: 16, scale: 10
    t.decimal "search_units_cost", precision: 16, scale: 10
    t.index ["chat_type", "chat_id"], name: "index_ruby_llm_usages_on_chat_type_and_chat_id"
    t.index ["message_type", "message_id"], name: "index_ruby_llm_usages_on_message_type_and_message_id"
    t.index ["owner_type", "owner_id"], name: "index_ruby_llm_usages_on_owner"
    t.index ["status"], name: "index_ruby_llm_usages_on_status"
    t.index ["workflow_id"], name: "index_ruby_llm_usages_on_workflow_id"
    t.check_constraint "operation::text = ANY (ARRAY['chat'::character varying, 'embedding'::character varying, 'moderation'::character varying, 'image'::character varying, 'speech'::character varying, 'transcription'::character varying, 'ocr'::character varying, 'rerank'::character varying, 'judgment'::character varying, 'video'::character varying, 'research'::character varying, 'code_execution'::character varying]::text[])", name: "ruby_llm_usages_operation_check"
    t.check_constraint "status::text = ANY (ARRAY['pending'::character varying, 'succeeded'::character varying, 'failed'::character varying, 'cancelled'::character varying]::text[])"
  end

  create_table "search_credentials", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "user_id", null: false
    t.string "provider", null: false
    t.string "display_name", null: false
    t.jsonb "credential_data", default: {}, null: false
    t.datetime "last_validated_at"
    t.text "last_error"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "active", default: false, null: false
    t.index ["user_id", "provider", "display_name"], name: "index_search_credentials_on_owner_provider_name", unique: true
    t.index ["user_id", "active"], name: "index_search_credentials_on_user_id_and_active"
  end

  create_table "sessions", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.uuid "user_id", null: false
    t.datetime "last_seen_at", null: false
    t.index ["last_seen_at"], name: "index_sessions_on_last_seen_at"
    t.index ["user_id", "last_seen_at"], name: "index_sessions_on_user_id_and_last_seen_at"
  end

  create_table "solid_cable_messages", force: :cascade do |t|
    t.binary "channel", null: false
    t.binary "payload", null: false
    t.datetime "created_at", null: false
    t.bigint "channel_hash", null: false
    t.index ["channel"], name: "index_solid_cable_messages_on_channel"
    t.index ["channel_hash"], name: "index_solid_cable_messages_on_channel_hash"
    t.index ["created_at"], name: "index_solid_cable_messages_on_created_at"
  end

  create_table "solid_cache_entries", force: :cascade do |t|
    t.integer "byte_size", null: false
    t.datetime "created_at", null: false
    t.binary "key", null: false
    t.bigint "key_hash", null: false
    t.binary "value", null: false
    t.index ["byte_size"], name: "index_solid_cache_entries_on_byte_size"
    t.index ["key_hash", "byte_size"], name: "index_solid_cache_entries_on_key_hash_and_byte_size"
    t.index ["key_hash"], name: "index_solid_cache_entries_on_key_hash", unique: true
  end

  create_table "solid_queue_blocked_executions", force: :cascade do |t|
    t.string "concurrency_key", null: false
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.bigint "job_id", null: false
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.index ["concurrency_key", "priority", "job_id"], name: "index_solid_queue_blocked_executions_for_release"
    t.index ["expires_at", "concurrency_key"], name: "index_solid_queue_blocked_executions_for_maintenance"
    t.index ["job_id"], name: "index_solid_queue_blocked_executions_on_job_id", unique: true
  end

  create_table "solid_queue_claimed_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.bigint "process_id"
    t.index ["job_id"], name: "index_solid_queue_claimed_executions_on_job_id", unique: true
    t.index ["process_id", "job_id"], name: "index_solid_queue_claimed_executions_on_process_id_and_job_id"
  end

  create_table "solid_queue_failed_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "error"
    t.bigint "job_id", null: false
    t.index ["job_id"], name: "index_solid_queue_failed_executions_on_job_id", unique: true
  end

  create_table "solid_queue_jobs", force: :cascade do |t|
    t.string "active_job_id"
    t.text "arguments"
    t.string "class_name", null: false
    t.string "concurrency_key"
    t.datetime "created_at", null: false
    t.datetime "finished_at"
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.datetime "scheduled_at"
    t.datetime "updated_at", null: false
    t.index ["active_job_id"], name: "index_solid_queue_jobs_on_active_job_id"
    t.index ["class_name"], name: "index_solid_queue_jobs_on_class_name"
    t.index ["finished_at"], name: "index_solid_queue_jobs_on_finished_at"
    t.index ["queue_name", "finished_at"], name: "index_solid_queue_jobs_for_filtering"
    t.index ["scheduled_at", "finished_at"], name: "index_solid_queue_jobs_for_alerting"
  end

  create_table "solid_queue_pauses", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "queue_name", null: false
    t.index ["queue_name"], name: "index_solid_queue_pauses_on_queue_name", unique: true
  end

  create_table "solid_queue_processes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "hostname"
    t.string "kind", null: false
    t.datetime "last_heartbeat_at", null: false
    t.text "metadata"
    t.string "name", null: false
    t.integer "pid", null: false
    t.bigint "supervisor_id"
    t.index ["last_heartbeat_at"], name: "index_solid_queue_processes_on_last_heartbeat_at"
    t.index ["name", "supervisor_id"], name: "index_solid_queue_processes_on_name_and_supervisor_id", unique: true
    t.index ["supervisor_id"], name: "index_solid_queue_processes_on_supervisor_id"
  end

  create_table "solid_queue_ready_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.index ["job_id"], name: "index_solid_queue_ready_executions_on_job_id", unique: true
    t.index ["priority", "job_id"], name: "index_solid_queue_poll_all"
    t.index ["queue_name", "priority", "job_id"], name: "index_solid_queue_poll_by_queue"
  end

  create_table "solid_queue_recurring_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.datetime "run_at", null: false
    t.string "task_key", null: false
    t.index ["job_id"], name: "index_solid_queue_recurring_executions_on_job_id", unique: true
    t.index ["task_key", "run_at"], name: "index_solid_queue_recurring_executions_on_task_key_and_run_at", unique: true
  end

  create_table "solid_queue_recurring_tasks", force: :cascade do |t|
    t.text "arguments"
    t.string "class_name"
    t.string "command", limit: 2048
    t.datetime "created_at", null: false
    t.text "description"
    t.string "key", null: false
    t.integer "priority", default: 0
    t.string "queue_name"
    t.string "schedule", null: false
    t.boolean "static", default: true, null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_solid_queue_recurring_tasks_on_key", unique: true
    t.index ["static"], name: "index_solid_queue_recurring_tasks_on_static"
  end

  create_table "solid_queue_scheduled_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.datetime "scheduled_at", null: false
    t.index ["job_id"], name: "index_solid_queue_scheduled_executions_on_job_id", unique: true
    t.index ["scheduled_at", "priority", "job_id"], name: "index_solid_queue_dispatch_all"
  end

  create_table "solid_queue_semaphores", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.string "key", null: false
    t.datetime "updated_at", null: false
    t.integer "value", default: 1, null: false
    t.index ["expires_at"], name: "index_solid_queue_semaphores_on_expires_at"
    t.index ["key", "value"], name: "index_solid_queue_semaphores_on_key_and_value"
    t.index ["key"], name: "index_solid_queue_semaphores_on_key", unique: true
  end

  create_table "users", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.integer "available_invites", default: 0, null: false
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.datetime "email_deactivated_at"
    t.string "email_deactivation_reason"
    t.string "name", default: "", null: false
    t.string "password_digest", null: false
    t.datetime "password_updated_at", null: false
    t.integer "state", default: 0, null: false
    t.datetime "suspended_at"
    t.string "unconfirmed_email"
    t.datetime "updated_at", null: false
    t.uuid "default_ai_credential_id"
    t.uuid "default_search_credential_id"
    t.datetime "last_seen_at"
    t.index ["default_ai_credential_id"], name: "index_users_on_default_ai_credential_id"
    t.index ["default_search_credential_id"], name: "index_users_on_default_search_credential_id"
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
    t.index ["email_deactivated_at"], name: "index_users_on_email_deactivated_at"
    t.index ["state"], name: "index_users_on_state"
    t.index ["unconfirmed_email"], name: "index_users_on_unconfirmed_email", where: "(unconfirmed_email IS NOT NULL)"
    t.check_constraint "available_invites >= 0", name: "users_available_invites_non_negative"
  end

  create_table "webhook_endpoints", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "feed_id", null: false
    t.text "encrypted_token", null: false
    t.datetime "last_received_at"
    t.integer "received_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["encrypted_token"], name: "index_webhook_endpoints_on_encrypted_token", unique: true
    t.index ["feed_id"], name: "index_webhook_endpoints_on_feed_id", unique: true
  end

  add_foreign_key "access_token_details", "access_tokens"
  add_foreign_key "access_tokens", "users"
  add_foreign_key "ai_credentials", "users"
  add_foreign_key "event_references", "events", on_delete: :cascade
  add_foreign_key "events", "users", on_delete: :nullify
  add_foreign_key "feed_entries", "feeds"
  add_foreign_key "feed_entry_uids", "feeds", on_delete: :cascade
  add_foreign_key "feed_identifications", "users"
  add_foreign_key "feed_metrics", "feeds", on_delete: :cascade
  add_foreign_key "feed_previews", "feeds"
  add_foreign_key "feed_previews", "search_credentials", on_delete: :nullify
  add_foreign_key "feed_previews", "users"
  add_foreign_key "feed_schedules", "feeds"
  add_foreign_key "feeds", "access_tokens"
  add_foreign_key "feeds", "ai_credentials", on_delete: :nullify
  add_foreign_key "feeds", "search_credentials", on_delete: :nullify
  add_foreign_key "feeds", "users"
  add_foreign_key "invites", "users", column: "created_by_user_id"
  add_foreign_key "invites", "users", column: "invited_user_id", on_delete: :nullify
  add_foreign_key "llm_chats", "ai_credentials", on_delete: :nullify
  add_foreign_key "llm_chats", "feeds", on_delete: :nullify
  add_foreign_key "llm_chats", "ruby_llm_models"
  add_foreign_key "llm_chats", "users"
  add_foreign_key "llm_messages", "llm_chats"
  add_foreign_key "permissions", "users"
  add_foreign_key "post_publications", "posts", on_delete: :cascade
  add_foreign_key "posts", "feed_entries"
  add_foreign_key "posts", "feeds"
  add_foreign_key "search_credentials", "users"
  add_foreign_key "sessions", "users"
  add_foreign_key "solid_queue_blocked_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_claimed_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_failed_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_ready_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_recurring_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_scheduled_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "users", "ai_credentials", column: "default_ai_credential_id", on_delete: :nullify
  add_foreign_key "users", "search_credentials", column: "default_search_credential_id", on_delete: :nullify
  add_foreign_key "webhook_endpoints", "feeds"
end
