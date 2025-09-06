require "test_helper"

class RecommendedRecipesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get recommended_recipes_index_url
    assert_response :success
  end
end
