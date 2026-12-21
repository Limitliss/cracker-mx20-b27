require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansRemindTest < Minitest::Test
  def test_never_reminds_on_or_before_checkout
    refute Loans.remind?(10, 10, 3)
    refute Loans.remind?(10, 7, 3)
    refute Loans.remind?(10, 9, 3)
    refute Loans.remind?(10, 10, 1)
  end

  def test_reminds_only_at_positive_interval_multiples
    assert Loans.remind?(10, 13, 3)
    assert Loans.remind?(10, 16, 3)
    assert Loans.remind?(10, 11, 1)
    refute Loans.remind?(10, 11, 3)
    refute Loans.remind?(10, 14, 3)
  end
end
