require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationFavouriteTest < Minitest::Test
  def test_tied_counts_choose_smallest_numeric_id_without_mutating_log
    log = [10, 2, 10, 2]
    assert_equal [2, 2], Circulation.favourite(log)
    assert_equal [10, 2, 10, 2], log
    assert_equal [2, 2], Circulation.favourite(log.reverse)
  end

  def test_count_takes_priority_over_id
    assert_equal [10, 3], Circulation.favourite([2, 2, 10, 10, 10])
  end

  def test_empty_and_single_book_logs
    assert_nil Circulation.favourite([])
    assert_equal [0, 1], Circulation.favourite([0])
  end
end
