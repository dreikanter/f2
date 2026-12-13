require "test_helper"

class Loader::LlmLoaderTest < ActiveSupport::TestCase
  def feed
    @feed ||= build(:feed, user: credential.user, ai_credential: credential,
                           feed_profile_key: "llm", ai_model: "gpt-5-nano", params: { "prompt" => "Daily roundup" })
  end

  def credential
    @credential ||= create(:ai_credential, :active)
  end

  test "#load should record an unexpected failure and propagate the original exception" do
    failure = ArgumentError.new("invalid input")

    feed.stub(:source_input, -> { raise failure }) do
      error = assert_raises(ArgumentError) { feed.loader_instance.load }
      assert_same failure, error
    end

    chat = LlmChat.sole
    assert_predicate chat, :failed?
    assert_equal "ArgumentError", chat.error_category
    assert_not_requested :any, /./
  end

  test "#load should handle a provider error before a chat exists" do
    failure = RubyLLM::ConnectionError.new("private provider details")

    credential.stub(:build_llm_provider, -> { raise failure }) do
      error = assert_raises(Loader::Error) { feed.loader_instance.load }
      assert_instance_of Loader::Error, error
      assert_equal "AI request failed. Please try again later.", error.message
      assert_same failure, error.cause
    end

    assert_empty LlmChat.all
  end
end
