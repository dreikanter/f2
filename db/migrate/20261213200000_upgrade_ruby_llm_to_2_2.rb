class UpgradeRubyLlmTo22 < ActiveRecord::Migration[8.2]
  def change
    add_column :llm_chats, :claim_token, :string
    add_column :llm_chats, :claimed_until, :datetime
    add_index :llm_chats, :claimed_until, where: "claim_token IS NOT NULL"

    add_column :llm_messages, :phase, :string
    add_column :llm_messages, :continuation, :text
    add_column :ruby_llm_tool_calls, :provider_call_id, :string
    add_column :ruby_llm_tool_calls, :namespace, :string
    add_column :ruby_llm_tool_calls, :claimed_until, :datetime

    change_table :ruby_llm_usages, bulk: true do |t|
      t.string :workflow_id, :workflow_name, :workflow_step_id, :workflow_step_name
      t.index :workflow_id
      t.integer :characters, :search_units
      t.decimal :audio_seconds, precision: 16, scale: 6
      t.decimal :characters_cost, :audio_seconds_cost, :search_units_cost, precision: 16, scale: 10
    end

    # Restoring the old constraint would reject usage already recorded by 2.2.
    up_only do
      remove_check_constraint :ruby_llm_usages, name: "ruby_llm_usages_operation_check"
      add_check_constraint :ruby_llm_usages,
        "operation IN ('chat', 'embedding', 'moderation', 'image', 'speech', 'transcription', 'ocr', 'rerank', 'judgment', 'video', 'research', 'code_execution')",
        name: "ruby_llm_usages_operation_check"
    end

    create_table :ruby_llm_queued_messages, id: :uuid, default: -> { "uuidv7()" } do |t|
      t.references :chat, polymorphic: true, type: :uuid, null: false
      t.references :sender, polymorphic: true, type: :uuid
      t.text :content
      t.boolean :steer, default: true, null: false
      t.timestamps
    end

    create_table :ruby_llm_chat_files, id: :uuid, default: -> { "uuidv7()" } do |t|
      t.references :chat, polymorphic: true, type: :uuid, null: false, index: false
      t.references :owner, polymorphic: true, type: :uuid
      t.string :path, null: false
      t.string :content_type
      t.bigint :byte_size
      t.string :digest
      t.text :text
      t.string :read_digest
      t.timestamps

      t.index [:chat_type, :chat_id, :path]
    end
  end
end
