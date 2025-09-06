require "test_helper"

class FitnessLogsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get fitness_logs_index_url
    assert_response :success
  end

  test "should get show" do
    get fitness_logs_show_url
    assert_response :success
  end

  test "should get new" do
    get fitness_logs_new_url
    assert_response :success
  end

  test "should get create" do
    get fitness_logs_create_url
    assert_response :success
  end
end
