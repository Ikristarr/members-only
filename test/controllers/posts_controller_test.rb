require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "guests can view posts without author names" do
    get root_path

    assert_response :success
    assert_select "p", text: "Author: Anonymous", count: 2
    assert_select "p", text: "Author: Alice", count: 0
  end

  test "members can see author names" do
    sign_in users(:one)

    get root_path

    assert_response :success
    assert_select "p", text: "Author: Alice"
    assert_select "p", text: "Author: David"
  end

  test "guests cannot access the new post page" do
    get new_post_path

    assert_redirected_to new_user_session_path
  end

  test "guests cannot create posts" do
    assert_no_difference "Post.count" do
      post posts_path, params: {
        post: { title: "Secret", body: "Hello" }
      }
    end

    assert_redirected_to new_user_session_path
  end

  test "members can create posts" do
    sign_in users(:one)

    assert_difference "Post.count", 1 do
      post posts_path, params: {
        post: { title: "My secret", body: "Hello everyone" }
      }
    end

    assert_redirected_to root_path
    assert_equal users(:one), Post.find_by!(title: "My secret").user
  end

  test "members cannot create empty posts" do
    sign_in users(:one)

    assert_no_difference "Post.count" do
      post posts_path, params: {
        post: { title: "", body: "" }
      }
    end

    assert_response 422
  end
end
