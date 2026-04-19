class Node {
  int value;
  Node? left;
  Node? right;

  Node(this.value);
}

class BinarySearchTree {
  Node? root;

  // Thêm phần tử
  void insert(int value) {
    root = _insertRec(root, value);
  }

  Node _insertRec(Node? node, int value) {
    if (node == null) {
      return Node(value);
    }

    if (value <= node.value) {
      node.left = _insertRec(node.left, value);
    } else {
      node.right = _insertRec(node.right, value);
    }

    return node;
  }

  // Tìm kiếm
  bool search(int value) {
    return _searchRec(root, value);
  }

  bool _searchRec(Node? node, int value) {
    if (node == null) return false;
    if (node.value == value) return true;

    if (value < node.value) {
      return _searchRec(node.left, value);
    } else {
      return _searchRec(node.right, value);
    }
  }

  // Duyệt cây (In-order)
  void inorder() {
    _inorderRec(root);
  }

  void _inorderRec(Node? node) {
    if (node != null) {
      _inorderRec(node.left);
      print(node.value);
      _inorderRec(node.right);
    }
  }
}

void main() {
  BinarySearchTree bst = BinarySearchTree();

  bst.insert(4);
  bst.insert(2);
  bst.insert(6);
  bst.insert(3);
  bst.insert(1);
  bst.insert(5);
  bst.insert(7);

  print("Duyệt cây:");
  bst.inorder();

  print("Tìm 3: ${bst.search(3)}");
  print("Tìm 8: ${bst.search(8)}");
}