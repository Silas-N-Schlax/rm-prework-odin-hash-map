require_relative 'linked_list'
# HashMap class
class HashMap
  attr_accessor :load_factor, :capacity, :buckets

  def initialize
    @load_factor = 0.75
    @capacity = 16
    @buckets = Array.new(@capacity) { LinkedList.new }
  end

  def hash(key)
    hash_code = 0
    prime_number = 31
    key.each_char { |char| hash_code = (prime_number * hash_code) + char.ord }
    hash_code
  end

  def set(key, value)
    index = hash(key) % @capacity
    raise IndexError if index.negative? || index >= @buckets.length

    list = @buckets[index]
    if list.contains?(key)
      node_index = list.index(key)
      return list.update_at(node_index, [key, value])
    end
    list.append([key, value])
    grow if load_factor?
  end

  def get(key)
    index = hash(key) % @capacity
    raise IndexError if index.negative? || index >= @buckets.length

    list = @buckets[index]
    node_index = list.index(key)
    list.at(node_index)[1]
  end

  def has?(key)
    index = hash(key) % capacity
    raise IndexError if index.negative? || index >= @buckets.length

    list = @buckets[index]
    has = list.contains?(key)
    has ? true : nil
  end

  def remove(key)
    index = hash(key) % capacity
    raise IndexError if index.negative? || index >= @buckets.length

    list = @buckets[index]
    node_index = list.index(key)
    p node_index
    list.remove_at(node_index)
  end

  def length(index = 0, size = 0)
    return size if index == @buckets.length

    length(index + 1, size + @buckets[index].size)
  end

  def clear
    @buckets = Array.new(@capacity) { LinkedList.new }
  end

  def keys(index = 0, list = [])
    return list if index == @buckets.length

    node_array = @buckets[index].to_a
    node_array.each { |item| list.push(item[0]) }
    keys(index + 1, list)
  end

  def values(index = 0, list = [])
    return list if index == @buckets.length

    node_array = @buckets[index].to_a
    node_array.each { |item| list.push(item[1]) }
    values(index + 1, list)
  end

  def entries(index = 0, list = [])
    return list if index == @buckets.length

    node_array = @buckets[index].to_a
    entries(index + 1, list + node_array)
  end

  def load_factor?
    return true if entries.length > (@capacity * @load_factor).to_i

    false
  end

  def grow
    all_entries = entries
    @capacity *= 2
    clear
    all_entries.each { |item| set(item[0], item[1]) }
  end

  
  # def grow
  #   old_hash = @buckets.dup
  #   @capacity = @capacity * 2
  #   @buckets = Array.new(@capacity) {LinkedList.new}
  #   old_hash.each_with_index { |node, index| @buckets[index] = node if !node.head.nil? }
  # end
end
