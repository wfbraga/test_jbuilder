require "test_helper"

class VeiclesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @veicle = veicles(:one)
  end

  test "should get index" do
    get veicles_url, as: :json
    assert_response :success
  end

  test "should create veicle" do
    assert_difference("Veicle.count") do
      post veicles_url, params: { veicle: { color: @veicle.color, name: @veicle.name, plate: @veicle.plate, type: @veicle.type, year: @veicle.year } }, as: :json
    end

    assert_response :created
  end

  test "should show veicle" do
    get veicle_url(@veicle), as: :json
    assert_response :success
  end

  test "should update veicle" do
    patch veicle_url(@veicle), params: { veicle: { color: @veicle.color, name: @veicle.name, plate: @veicle.plate, type: @veicle.type, year: @veicle.year } }, as: :json
    assert_response :success
  end

  test "should destroy veicle" do
    assert_difference("Veicle.count", -1) do
      delete veicle_url(@veicle), as: :json
    end

    assert_response :no_content
  end
end
