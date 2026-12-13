require "test_helper"
require_relative "../../db/migrate/20261213200000_upgrade_ruby_llm_to_2_2"

class UpgradeRubyLlmTo22Test < ActiveSupport::TestCase
  test "#change should preserve code execution usage through rollback and reapplication" do
    usage = create(:ruby_llm_usage, chat: nil, operation: "code_execution")
    migration = UpgradeRubyLlmTo22.new

    migration.migrate(:down)
    assert_not LlmUsage.connection.table_exists?(:ruby_llm_queued_messages)
    assert_equal "code_execution", LlmUsage.where(id: usage.id).pick(:operation)

    migration.migrate(:up)
    assert LlmUsage.connection.table_exists?(:ruby_llm_queued_messages)
    assert_equal "code_execution", usage.reload.operation
    assert_equal BigDecimal("0.03"), usage.total_cost
  ensure
    LlmUsage.reset_column_information
  end
end
