class Node
  include Comparable
  attr_accessor :data, :left, :right
  def initialize(data)
    @data = data
    @left = nil
    @right = nil
  end

  def <=>(other)
    return nil unless other.is_a?(Node)
    data <=> other.data  
  end
end

class Tree
  attr_accessor :root
  def initialize(array)
    @root = build_tree(array.uniq.sort, 0, array.uniq.length - 1)
  end

  def build_tree(array, start, last)
    if start > last
      return nil
    end
    middle = (start + (last - start) / 2).floor
    root = Node.new(array[middle])
    root.left = build_tree(array, start, middle - 1)
    root.right = build_tree(array, middle + 1, last )
    root
  end

  def insert(root, key)
    if root == nil
      return Node.new(key)
    end

    if key == root.data
      root
    end
    
    if key > root.data
      root.right = insert(root.right, key)
    elsif key < root.data
      root.left = insert(root.left, key)
    end
    root
  end

  def delete(target, root)
    if target == root.data
      if root.right == nil && root.left == nil
        puts "leaf node"
      elsif root.right != nil && root.left != nil
        puts "has two children" 
      elsif root.right != nil || root.left != nil
        puts "has one child"
     
      end
    end
    if target > root.data
      delete(target, root.right)
    elsif target < root.data
      delete(target, root.left)
    end
  end

  def pretty_print(node = @root, prefix = '', is_left = true)
    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", false) if node.right
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", true) if node.left
  end
end

tree = Tree.new([1, 7, 4, 23, 8, 9, 4, 3, 5, 7, 9, 67, 6345, 324])
tree.insert(tree.root, 6500)
tree.delete(5, tree.root)

