require "test_helper"

class PeronControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get peron_index_url
    assert_response :success
  end

  test "should get new" do
    get peron_new_url
    assert_response :success
  end

  test "should get create" do
    get peron_create_url
    assert_response :success
  end

  test "should get show" do
    get peron_show_url
    assert_response :success
  end
end
