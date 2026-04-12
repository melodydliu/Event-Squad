require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "valid user" do
    user = User.new(
      email_address: "test@example.com",
      password: "password",
      first_name: "Test",
      last_name: "User",
      role: "business"
    )
    assert user.valid?
  end

  test "requires first name" do
    user = users(:alice)
    user.first_name = ""
    assert_not user.valid?
    assert_includes user.errors[:first_name], "can't be blank"
  end

  test "requires last name" do
    user = users(:alice)
    user.last_name = ""
    assert_not user.valid?
    assert_includes user.errors[:last_name], "can't be blank"
  end

  test "role must be valid" do
    user = users(:alice)
    user.role = "invalid"
    assert_not user.valid?
  end

  test "full name" do
    assert_equal "Alice Johnson", users(:alice).full_name
  end

  test "business? returns true for business role" do
    assert users(:alice).business?
    assert_not users(:bob).business?
  end

  test "freelancer? returns true for freelancer role" do
    assert users(:bob).freelancer?
    assert_not users(:alice).freelancer?
  end

  test "both role is business and freelancer" do
    carol = users(:carol)
    assert carol.business?
    assert carol.freelancer?
  end

  test "downcases and strips email_address" do
    user = User.new(email_address: " DOWNCASED@EXAMPLE.COM ")
    assert_equal("downcased@example.com", user.email_address)
  end
end
