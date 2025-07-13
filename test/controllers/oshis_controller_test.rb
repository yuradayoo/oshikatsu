require "test_helper"

class OshisControllerTest < ActionDispatch::IntegrationTest
  setup do
    @oshi = oshis(:one)
  end

  test "should get index" do
    get oshis_url
    assert_response :success
  end

  test "should get new" do
    get new_oshi_url
    assert_response :success
  end

  test "should create oshi" do
    assert_difference("Oshi.count") do
      post oshis_url, params: { oshi: { description: @oshi.description, genre_id: @oshi.genre_id, id: @oshi.id, name: @oshi.name } }
    end

    assert_redirected_to oshi_url(Oshi.last)
  end

  test "should show oshi" do
    get oshi_url(@oshi)
    assert_response :success
  end

  test "should get edit" do
    get edit_oshi_url(@oshi)
    assert_response :success
  end

  test "should update oshi" do
    patch oshi_url(@oshi), params: { oshi: { description: @oshi.description, genre_id: @oshi.genre_id, id: @oshi.id, name: @oshi.name } }
    assert_redirected_to oshi_url(@oshi)
  end

  test "should destroy oshi" do
    assert_difference("Oshi.count", -1) do
      delete oshi_url(@oshi)
    end

    assert_redirected_to oshis_url
  end
end
