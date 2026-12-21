require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_accepts_isbn_with_leftmost_weight_one
    assert Catalog.checksum?('9780306406157'.freeze)
    assert Catalog.checksum?('9780131103627'.freeze)
  end

  def test_rejects_checksum_valid_only_with_reversed_weights
    refute Catalog.checksum?('9780306406159'.freeze)
  end

  def test_checks_every_possible_check_digit
    prefix = '978030640615'
    valid_digits = (0..9).select { |digit| Catalog.checksum?(prefix + digit.to_s) }
    assert_equal [7], valid_digits
  end
end
