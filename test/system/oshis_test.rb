require "application_system_test_case"

class OshisTest < ApplicationSystemTestCase
  setup do
    @oshi = oshis(:one)
  end

  test "visiting the index" do
    visit oshis_url
    assert_selector "h1", text: "Oshis"
  end

  test "should create oshi" do
    visit oshis_url
    click_on "New oshi"

    fill_in "Description", with: @oshi.description
    fill_in "Genre", with: @oshi.genre_id
    fill_in "Id", with: @oshi.id
    fill_in "Name", with: @oshi.name
    click_on "Create Oshi"

    assert_text "Oshi was successfully created"
    click_on "Back"
  end

  test "should update Oshi" do
    visit oshi_url(@oshi)
    click_on "Edit this oshi", match: :first

    fill_in "Description", with: @oshi.description
    fill_in "Genre", with: @oshi.genre_id
    fill_in "Id", with: @oshi.id
    fill_in "Name", with: @oshi.name
    click_on "Update Oshi"

    assert_text "Oshi was successfully updated"
    click_on "Back"
  end

  test "should destroy Oshi" do
    visit oshi_url(@oshi)
    click_on "Destroy this oshi", match: :first

    assert_text "Oshi was successfully destroyed"
  end
end
