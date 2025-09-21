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

    assert_nil(hm.get("huga"))

    hm.put("hoge", "This is a value.")
    assert_equal("This is a value.", hm.get("hoge"))
  end

  def test_delete
    hm = HashMap.new

    hm.put("hoge", "This is a value.")
    assert_equal("This is a value.", hm.get("hoge"))

    hm.delete("hoge")
    assert_nil(hm.get("hoge"))
  end

  def test_put
    hm = HashMap.new

    hm.put("hoge", "Value1")
    hm.put("geho", "Value2")

    assert_equal("Value1", hm.get("hoge"))
    assert_equal("Value2", hm.get("geho"))
  end
end
