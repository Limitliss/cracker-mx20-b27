require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansExtendDueTest < Minitest::Test
  def test_overdue_renewal_starts_after_today
    assert_equal 24, Loans.extend_due(20, 10, 4)
    assert_equal 21, Loans.extend_due(20, 10, 1)
  end

  def test_early_and_same_day_renewals_start_after_previous_due_date
    assert_equal 24, Loans.extend_due(10, 20, 4)
    assert_equal 24, Loans.extend_due(20, 20, 4)
  end
end
