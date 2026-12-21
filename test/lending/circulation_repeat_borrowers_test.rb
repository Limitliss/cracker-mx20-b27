require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationRepeatBorrowersTest < Minitest::Test
  def test_includes_exactly_two_loans_once_in_ascending_order
    log = [8, 3, 8, 1, 3, 3, 9]
    assert_equal [3, 8], Circulation.repeat_borrowers(log)
    assert_equal [8, 3, 8, 1, 3, 3, 9], log
  end

  def test_empty_single_and_zero_id_boundaries
    assert_equal [], Circulation.repeat_borrowers([])
    assert_equal [], Circulation.repeat_borrowers([0, 2])
    assert_equal [0], Circulation.repeat_borrowers([0, 0])
  end
end
