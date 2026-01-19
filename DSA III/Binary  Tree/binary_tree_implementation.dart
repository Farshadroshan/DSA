// import 'dart:io';

// class Node{
//   int data;
//   Node? left;
//   Node? right;

//   Node(this.data);
// }

// class BinarTree{
//   Node? root;

// void insert(int value) {
//     Node newNode = Node(value);

//     if (root == null) {
//       root = newNode;
//       return;
//     }

//     List<Node?> queue = [];
//     queue.add(root);

//     while (queue.isNotEmpty) {
//       Node? current = queue.removeAt(0);

//       if (current!.left == null) {
//         current.left = newNode;
//         break;
//       } else {
//         queue.add(current.left);
//       }

//       if (current.right == null) {
//         current.right = newNode;
//         break;
//       } else {
//         queue.add(current.right);
//       }
//     }
//   }

//      void updateNode(Node? node, int oldValue, int newValue) {
//      if (node == null) return;

//      if (node.data == oldValue) {
//        node.data = newValue;
//        return;
//      }

//      updateNode(node.left, oldValue, newValue);
//      updateNode(node.right, oldValue, newValue);
//    }


//   void inorder(Node? node){
//     if(node == null) return;
//     inorder(node.left);
//     stdout.write("${node.data} ");
//     inorder(node.right);
//   }

//   void preorder(Node? node){
//     if(node == null) return;
//     stdout.write("${node.data} ");
//     preorder(node.left);
//     preorder(node.right);
//   }

//   void postorder(Node? node){
//     if(node == null) return;
//     postorder(node.left);
//     postorder(node.right);
//     stdout.write("${node.data} ");
//   }

//   void levelOrder(Node? node){
//     if(node == null) return ;

//     List<Node?> queue = [];
//     queue.add(node);

//     while(queue.isNotEmpty){
//       Node? current = queue.removeAt(0);
//       stdout.write("${current!.data} ");

//       if(current.left != null ) queue.add(current.left);
//       if(current.right != null ) queue.add(current.right);
//     }
//   }

//   bool isBalanced(Node? node){
//     return checkHeight(node) != -1;
//   }
//   int checkHeight(Node? node){
//     if(node == null) return 0;

//     int leftHeight = checkHeight(node.left);
//     if(leftHeight == -1) return -1;

//     int rightHeight = checkHeight(node.right);
//     if(rightHeight == -1) return -1;

//     if((leftHeight - rightHeight).abs() > 1){
//       return -1;
//     }

//     return 1 + (leftHeight > rightHeight ? leftHeight : rightHeight);

//   }

// }

// void main(){
//   BinarTree tree = BinarTree();

//   tree.insert(1);
//   tree.insert(2);
//   tree.insert(3);
//   tree.insert(4);
//   tree.insert(5);
//   tree.insert(6);
//   tree.insert(7);


//   print('Inorder travesal');
//   tree.inorder(tree.root);

//   print('\n preorder travesal');
//   tree.preorder(tree.root);

//   print('\n postorder travesal');
//   tree.postorder(tree.root);

//   print('\n level order traversal');
//   tree.levelOrder(tree.root);

//   tree.updateNode(tree.root, 5, 50); // changes 5 → 50
  
//   print('\n tree balanced? ${tree.isBalanced(tree.root)}');
// }

import 'dart:io';

class Node {
  int data;
  Node? left;
  Node? right;

  Node(this.data);
}

class BinaryTree {
  Node? root;

  /* ---------------- INSERT (LEVEL ORDER) ---------------- */
  void insert(int value) {
    Node newNode = Node(value);

    if (root == null) {
      root = newNode;
      return;
    }

    List<Node?> queue = [];
    queue.add(root);

    while (queue.isNotEmpty) {
      Node? current = queue.removeAt(0);

      if (current!.left == null) {
        current.left = newNode;
        break;
      } else {
        queue.add(current.left);
      }

      if (current.right == null) {
        current.right = newNode;
        break;
      } else {
        queue.add(current.right);
      }
    }
  }

  /* ---------------- TRAVERSALS ---------------- */
  void inorder(Node? node) {
    if (node == null) return;
    inorder(node.left);
    stdout.write("${node.data} ");
    inorder(node.right);
  }

  void preorder(Node? node) {
    if (node == null) return;
    stdout.write("${node.data} ");
    preorder(node.left);
    preorder(node.right);
  }

  void postorder(Node? node) {
    if (node == null) return;
    postorder(node.left);
    postorder(node.right);
    stdout.write("${node.data} ");
  }

  void levelOrder(Node? node) {
    if (node == null) return;

    List<Node?> queue = [];
    queue.add(node);

    while (queue.isNotEmpty) {
      Node? current = queue.removeAt(0);
      stdout.write("${current!.data} ");

      if (current.left != null) queue.add(current.left);
      if (current.right != null) queue.add(current.right);
    }
  }

  /* ---------------- TOTAL NODES ---------------- */
  int totalNodes(Node? node) {
    if (node == null) return 0;
    return 1 + totalNodes(node.left) + totalNodes(node.right);
  }

  /* ---------------- LEAF NODES ---------------- */
  int leafNodes(Node? node) {
    if (node == null) return 0;
    if (node.left == null && node.right == null) return 1;
    return leafNodes(node.left) + leafNodes(node.right);
  }

  /* ---------------- NON-LEAF NODES ---------------- */
  int nonLeafNodes(Node? node) {
    if (node == null) return 0;
    if (node.left == null && node.right == null) return 0;
    return 1 + nonLeafNodes(node.left) + nonLeafNodes(node.right);
  }

  /* ---------------- HEIGHT ---------------- */
  int height(Node? node) {
    if (node == null) return -1;
    int left = height(node.left);
    int right = height(node.right);
    return 1 + (left > right ? left : right);
  }

  /* ---------------- DEPTH ---------------- */
  int depth(Node? node, int value, int level) {
    if (node == null) return -1;
    if (node.data == value) return level;

    int left = depth(node.left, value, level + 1);
    if (left != -1) return left;

    return depth(node.right, value, level + 1);
  }

  /* ---------------- SEARCH ---------------- */
  bool search(Node? node, int value) {
    if (node == null) return false;
    if (node.data == value) return true;
    return search(node.left, value) || search(node.right, value);
  }

  /* ---------------- MAX VALUE ---------------- */
  int maxValue(Node? node) {
    if (node == null) return -999999;
    int left = maxValue(node.left);
    int right = maxValue(node.right);
    return [node.data, left, right].reduce((a, b) => a > b ? a : b);
  }

  /* ---------------- MIN VALUE ---------------- */
  int minValue(Node? node) {
    if (node == null) return 999999;
    int left = minValue(node.left);
    int right = minValue(node.right);
    return [node.data, left, right].reduce((a, b) => a < b ? a : b);
  }

  /* ---------------- NODE SUM ---------------- */
  int nodeSum(Node? node) {
    if (node == null) return 0;
    return node.data + nodeSum(node.left) + nodeSum(node.right);
  }

  /* ---------------- LEAF NODE SUM ---------------- */
  int leafSum(Node? node) {
    if (node == null) return 0;
    if (node.left == null && node.right == null) return node.data;
    return leafSum(node.left) + leafSum(node.right);
  }

  /* ---------------- DUPLICATE REMOVE ---------------- */
  void removeDuplicates() {
    Set<int> seen = {};
    root = removeDupRec(root, seen);
  }

  Node? removeDupRec(Node? node, Set<int> seen) {
    if (node == null) return null;

    if (seen.contains(node.data)) {
      return null;
    }

    seen.add(node.data);
    node.left = removeDupRec(node.left, seen);
    node.right = removeDupRec(node.right, seen);
    return node;
  }
}

void main() {
  BinaryTree tree = BinaryTree();

  tree.insert(1);
  tree.insert(2);
  tree.insert(3);
  tree.insert(4);
  tree.insert(5);
  tree.insert(6);
  tree.insert(7);
  tree.insert(3); // duplicate

  print("Inorder:");
  tree.inorder(tree.root);

  print("\nTotal Nodes: ${tree.totalNodes(tree.root)}");
  print("Leaf Nodes: ${tree.leafNodes(tree.root)}");
  print("Non Leaf Nodes: ${tree.nonLeafNodes(tree.root)}");
  print("Height: ${tree.height(tree.root)}");
  print("Depth of 5: ${tree.depth(tree.root, 5, 0)}");
  print("Max Value: ${tree.maxValue(tree.root)}");
  print("Min Value: ${tree.minValue(tree.root)}");
  print("Search 6: ${tree.search(tree.root, 6)}");
  print("Node Sum: ${tree.nodeSum(tree.root)}");
  print("Leaf Sum: ${tree.leafSum(tree.root)}");

  tree.removeDuplicates();
  print("\nAfter removing duplicates:");
  tree.inorder(tree.root);
}
