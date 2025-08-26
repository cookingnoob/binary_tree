class Node
  include Comparable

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
  def initialize(array)
    @array = array
    @root = nil
  end

  def build_tree
    p @array.uniq.sort
    # create a node
    # sort
    # remove duplicates
    # returns level 0 root node  
  end
end

test = Tree.new([1, 7, 4, 23, 8, 9, 4, 3, 5, 7, 9, 67, 6345, 324])
test.build_tree