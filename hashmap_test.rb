require 'minitest/autorun'
require "minitest/pride"

require_relative './hashmap'

class HashMapTest < Minitest::Test
  def test_rolling_hash
    assert_raises(RuntimeError) do
      HashMap.rolling_hash(399)
    end

    assert_raises(RuntimeError) do
      HashMap.rolling_hash("")
    end

    assert_equal(447, HashMap.rolling_hash("hoge"))
    assert_equal(182458, HashMap.rolling_hash("あいうえお" * 100))
  end

  def test_get
    hm = HashMap.new

    hm.put("hoge", "This is a value.")
    assert_equal("This is a value.", hm.get("hoge"))
  end
end
