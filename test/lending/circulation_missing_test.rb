require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationMissingTest < Minitest::Test
  def test_each_stock_entry_satisfies_only_one_request
    requests = [7, 2, 7, 2, 7].freeze
    stock = [7, 2].freeze
    assert_equal [7, 2, 7], Circulation.missing(requests, stock)
    assert_equal [7, 2, 7, 2, 7], requests
    assert_equal [7, 2], stock
  end

  def test_duplicate_stock_entries_each_satisfy_a_request
    assert_equal [7], Circulation.missing([7, 7, 7], [7, 7])
    assert_equal [], Circulation.missing([7, 7], [7, 7, 7])
  end

  def test_empty_and_unavailable_stock_preserve_request_order
    assert_equal [2, 1, 2], Circulation.missing([2, 1, 2], [])
    assert_equal [2, 1, 2], Circulation.missing([2, 1, 2], [3])
    assert_equal [], Circulation.missing([], [3])
  end
end
