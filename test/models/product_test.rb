require "test_helper"

class ProductTest < ActiveSupport::TestCase
  include ActionMailer::TestHelper
  # test "the truth" do

  #   assert true
  # end
  # #fuckass tests
  test "sends email noti wen bak in stock" do
    product = products(:tshirt)

    # Set product out of stock
    product.update(inventory_count: 0)

    assert_emails 2 do
      product.update(inventory_count: 99)
    end
  end
end
