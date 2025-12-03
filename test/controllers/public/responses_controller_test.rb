require "test_helper"

class Public::ResponsesControllerTest < ActionDispatch::IntegrationTest
  test "should get create" do
    get public_responses_create_url
    assert_response :success
  end

  test "should get show" do
    get public_responses_show_url
    assert_response :success
  end
end
