class HashMap
  ROLLING_HASH_BASE = 7
  ROLLING_HASH_MODULUS = 1_000_007

  def self.rolling_hash(str)
    raise "The key must be String" unless str.is_a? String
    raise "The key must be not empty" if str.empty?

    str.chars.map { |c| c.ord + ROLLING_HASH_BASE }.sum % ROLLING_HASH_MODULUS
  end

  def initialize
    @keys = []
    @values = []
  end

  def put(key, value)
    idx = self.class.rolling_hash(key)
    if @keys.size < idx
      @keys.fill(nil, @keys.size...idx)
      @values.fill(nil, @values.size...idx)
    end
    while @keys[idx]
      idx += 1
    end
    @keys[idx] = key
    @values[idx] = value
  end

  def get(key)
    idx = get_index(key)

    idx ? @values[idx] : nil
  end

  def delete(key)
    idx = get_index(key)

    return nil if idx >= @keys.size
    value = @values[idx]
    @values[idx] = nil
    value
  end

  private def get_index(key)
    idx = self.class.rolling_hash(key)
    keys_length = @keys.size

    while idx < keys_length && @keys[idx] != key
      idx += 1
    end

    idx < keys_length ? idx : nil
  end
end
