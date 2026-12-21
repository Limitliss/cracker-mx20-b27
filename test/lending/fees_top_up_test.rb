require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesTopUpTest < Minitest::Test
  def test_exact_shortfalls_do_not_buy_an_extra_pack
    assert_equal 200, Fees.top_up(25, 0)
    assert_equal 400, Fees.top_up(57, 7)
  end

  def test_rounds_partial_packs_up
    assert_equal 200, Fees.top_up(8, 7)
    assert_equal 200, Fees.top_up(31, 7)
    assert_equal 400, Fees.top_up(33, 7)
  end

  def test_existing_credit_covers_need
    assert_equal 0, Fees.top_up(0, 0)
    assert_equal 0, Fees.top_up(25, 25)
    assert_equal 0, Fees.top_up(20, 25)
  end
end
