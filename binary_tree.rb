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

  def successor(current)
    current = current.right
    while current != nil && current.left != nil
      current = current.right
    end
    current
  end

  def delete(root, target)
    if root == nil
      return root
    end

    if target < root.data
      root.left = delete(root.left, target)
    elsif target > root.data
      root.right = delete(root.right, target)
    else
      if root.left == nil
        return root.right
      elsif root.right == nil
        return root.left
      else
        succ = successor(root)
        root.data = succ.data
        root.right = delete(root.right, succ.data)
      end
    end
    return root
  end

  def find(target, root)
    if root == nil
      return nil
    end
    if target == root.data
      return root
    end
    if target > root.data
      find(target, root.right)
    else 
      find(target, root.left)
    end
  end

  def level_order
    queue = [@root]
    result = []
    while !queue.empty?
      current = queue[0]
      if current.left != nil
        queue.push(current.left)
      end
      if current.right != nil
        queue.push(current.right)
      end
      if block_given?
        result << yield(current.data)
      else
        result.push(current.data)
      end
      queue.shift
    end
    result
  end

  def inorder(root,result = [], &my_block)
    if root == nil
      return
    end
    inorder(root.left, result, &my_block)
    if block_given?
     result << my_block.call(root.data)
    else
      result << root.data
    end
    inorder(root.right, result, &my_block)
    result
  end

  def preorder(root, result = [], &my_block)
    if root == nil
      return 
    end
    if block_given?
      result << my_block.call(root.data)
    else
      result << root.data
    end
    preorder(root.left, result, &my_block)
    preorder(root.right, result, &my_block)
    result
  end

  def postorder(root, result = [], &my_block)
    if root == nil
      return
    end
    postorder(root.left, result, &my_block)
    postorder(root.right, result, &my_block)
    if block_given?
      result << my_block.call(root.data)
    else
    result << root.data
    end
  end

  def height(target, root)
    node = find(target, root)
    result = 0
    queue = [node]
    while !queue.empty?
      level_size = queue.length
      i = 0
      while i < level_size
        curr = queue.shift
        if curr.left
          queue.push(curr.left)
        end
        if curr.right
          queue.push(curr.right)
        end
        i += 1
      end
      result += 1
    end
    result - 1
  end

  def depth(target)
    current = @root
    result = 0
    while current.data != target
      if current == nil
        return nil
      end
      if target > current.data
        current = current.right
        result += 1
      end
      if target < current.data
        current = current.left
        result += 1
      end
    end
      result
  end

  def balancedRec(root)
    if root == nil
      return 0
    end

    left = balancedRec(root.left)
    right = balancedRec(root.right)

    if left == -1 || right == -1 || (left - right).abs > 1
      return - 1
    end

    return [left, right].max + 1
  end

  def balanced?(root)
    balancedRec(root) > 0
  end

  def rebalance
    if !balanced?(@root)
      array = level_order
      @root = build_tree(array.uniq.sort, 0, array.uniq.length - 1)
    else
      puts "tree is already balanced"
    end
  end

  def pretty_print(node = @root, prefix = '', is_left = true)
    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", false) if node.right
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", true) if node.left
  end
end

# tree = Tree.new([1, 7, 4, 23, 8, 9, 4, 3, 5, 7, 9, 67, 6345, 324])
tree = Tree.new(Array.new(15) { rand(1..100)})
tree.insert(tree.root, 105)
tree.insert(tree.root, 103)
tree.insert(tree.root, 130)
tree.insert(tree.root, 110)
tree.insert(tree.root, 114)
tree.insert(tree.root, 7000)
tree.insert(tree.root, 102)
tree.insert(tree.root, 200)
tree.insert(tree.root, 113)
tree.insert(tree.root, 113)
tree.rebalance
tree.pretty_print