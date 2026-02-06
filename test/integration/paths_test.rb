require "test_helper"

class PathsTest < ActionDispatch::IntegrationTest
  setup do
    @professor = Professor.create!(name: "Dr. Test Instructor", department: "Computer Science")
    @course = Course.create!(code: "CS 199", title: "Special Topics", description: "Test course.", professor: @professor)
    @user = User.create!(name: "Test User", email: "tester@example.com", password: "password123", password_confirmation: "password123")
  end

  test "public pages respond successfully" do
    get root_path
    assert_response :success

    get courses_path
    assert_response :success

    get course_path(@course)
    assert_response :success

    get professors_path
    assert_response :success

    get professor_path(@professor)
    assert_response :success

    get search_path
    assert_response :success

    get new_user_path
    assert_response :success

    get new_session_path
    assert_response :success

    get schedule_path(@user.schedule)
    assert_response :success
  end

  test "course creation path requires login" do
    get new_course_path
    assert_redirected_to new_session_path

    sign_in_as(@user)
    get new_course_path
    assert_response :success
  end

  private

  def sign_in_as(user)
    post session_path, params: { email: user.email, password: "password123" }
  end
end
