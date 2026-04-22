require_relative 'lib/hash_map'

test = HashMap.new

# ^ Populate to load factor
test.set('apple', 'red')
test.set('banana', 'yellow')
test.set('carrot', 'orange')
test.set('dog', 'brown')
test.set('elephant', 'gray')
test.set('frog', 'green')
test.set('grape', 'purple')
test.set('hat', 'black')
test.set('ice cream', 'white')
test.set('jacket', 'blue')
test.set('kite', 'pink')
test.set('lion', 'golden')

# ^ Cross Load factor
test.set('moon', 'silver')
# * Check: should return 32
p test.buckets.length

# ---

# ^ Rewrites item with same key, does not add new item to linked list
test.set('moon', 'red')
# * Check: should return ["moon", "red"]
p test.entries[0]

# ---

# * Check: should return "red"
p test.get('apple')

# ---

# * Check: should return true
p test.has?('apple')

# ---

# ^ Remove apple from has map
p test.remove('apple')
# * Check: should return false
p test.keys.include?('apple')

# ---

# * Check: should return 12
p test.length

# ---

# * Check: should return array of keys from above
p test.keys

# ---

# * Check: should return array of values from above
p test.values

# ---

# * Check: should return array of [key, value] pairs from above
p test.entries

# ---

# * Check: should return false
p test.load_factor?

# ---

# ^ Clear Hash map
test.clear
# * Check: should return true
p test.entries.empty?
