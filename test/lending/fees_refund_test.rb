require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesRefundTest < Minitest::Test
  def test_rounds_proportional_amount_to_nearest_cent_with_halves_up
    assert_equal 67, Fees.refund(100, 2, 3)
    assert_equal 33, Fees.refund(100, 1, 3)
    assert_equal 51, Fees.refund(101, 1, 2)
    assert_equal 1, Fees.refund(1, 1, 2)
  end

  def test_zero_and_full_unused_terms
    assert_equal 0, Fees.refund(101, 0, 3)
    assert_equal 101, Fees.refund(101, 3, 3)
    assert_equal 0, Fees.refund(0, 2, 3)
    assert_equal 101, Fees.refund(101, 1, 1)
  end

  def test_large_integer_amounts_remain_exact
    total = 10**20 + 1
    assert_equal 50_000_000_000_000_000_001, Fees.refund(total, 1, 2)
  end
end
