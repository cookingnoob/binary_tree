class Node
  include Comparable
  attr_accessor :data, :left, :right
  def initialize(data, left, right)
    @data = data
    @left = left
    @right = right
  end

  def <=>(other)
    @data <=> other.data
  end
end

class Tree
  attr_accessor :root
  def initialize(array)
    @root = build_tree(array.uniq.sort, 0, array.uniq.length)
  end

  def build_tree(array, start, last)
    if start > last
      return nil
    end
    middle = (start + (last - start) / 2).floor
    
  end
end

tree = Tree.new([1, 7, 4, 23, 8, 9, 4, 3, 5, 7, 9, 67, 6345, 324])

