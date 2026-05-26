require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "comment requires a post" do
    # 1. Create a user
    user = User.create!(email: "test@example.com", password: "password")
    # 2. Create a comment with user but post: nil
    comment = Comment.new(body: "Great post!", user: user, post: nil)
    # 3. Assert the comment is NOT valid
    assert_not comment.valid?
  end
end
