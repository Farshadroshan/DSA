import 'dart:io';


class Node{
  int data;
  Node? left;
  Node? right;

  Node(this.data);
}

class BinarySearchTree{
  Node? root;

  void insert(int data){
    root = insert_rec(root, data);
  }

  Node insert_rec(Node? node , int data){

    if(node == null){
      return Node(data);
    }

    if(data < node.data){
      node.left = insert_rec(node.left, data);
    }else if(data > node.data){
      node.right = insert_rec(node.right, data);
    }
    return node;
  }


  bool search(int value){
    return search_rec(root, value);
  }

  bool search_rec(Node? node , int value){
    if(node == null) return false;
    if(node.data == value) return true;

    if(value < node.data){
      return search_rec(node.left, value);
    }else{
      return search_rec(node.right, value);
    }
  }

  void delete(int value){
    root = delete_rec(root , value);
  }

    Node? delete_rec(Node? node, data) {
    if (node == null) {
      return null;
    }
    if (data < node.data) {
      node.left = delete_rec(node.left, data);
    } else if (data > node.data) {
      node.right = delete_rec(node.right, data);
    } else {
      if (node.left == null && node.right == null) {
        return null;
      } else if (node.left == null) {
        return node.right;
      } else if (node.right == null) {
        return node.left;
      }
      Node successer = minValue(node.right);
      node.data = successer.data;
      node.right = delete_rec(node.right, successer.data);
    }
    return node;
  }

  Node minValue(Node? node){
    while(node!.left != null){
      node = node.left;
    }
    return node;
  }

  int height(Node? node) {
    if (node == null) return 0; // base condition
    int leftHeight = height(node.left);
    int rightHeight = height(node.right);
    return 1 + (leftHeight > rightHeight ? leftHeight : rightHeight);
  }

  void update(int oldValue ,int newValue){
    if(search(oldValue)){
      delete(oldValue);
      insert(newValue);
    }
  }

  bool isBst() {
    return isBStRec(root, null, null);
  }

  bool isBStRec(Node? node, int? min, int? max) {
    if (node == null) {
      return true;
    }
    if (min != null && node.data <= min || max != null && node.data >= max) {
      return false;
    }
    return isBStRec(node.left, min, node.data) &&
        isBStRec(node.right, node.data, max);
  }

  int findclosest(int target) {
    return closestrec(root, target, root!.data);
  }

  int closestrec(Node? node, int target, int closest) {
    if (node == null) {
      return closest;
    }

    if ((target - node.data).abs() < (target - closest).abs()) {
      closest = node.data;
    }

    if (target < node.data) {
      return closestrec(node.left, target, closest);
    } else if (target > node.data) {
      return closestrec(node.right, target, closest);
    } else {
      return node.data;
    }
  }

  bool isBalanced() {
    return checkHeight(root) != -1;
  }

  int checkHeight(Node? node) {
    if (node == null) return 0;

    int leftHeight = checkHeight(node.left);
    if (leftHeight == -1) return -1;

    int rightHeight = checkHeight(node.right);
    if (rightHeight == -1) return -1;

    if ((leftHeight - rightHeight).abs() > 1) {
      return -1;
    }

    return 1 + (leftHeight > rightHeight ? leftHeight : rightHeight);
  }

  int findDepth(int value) {
    return depthRec(root, value, 0);
  }

  int depthRec(Node? node, int value, int depth) {
    if (node == null) return -1; // not found

    if (node.data == value) return depth;

    if (value < node.data) {
      return depthRec(node.left, value, depth + 1);
    } else {
      return depthRec(node.right, value, depth + 1);
    }
  }




  void inorder(Node? node){
    if(node == null) return;

    inorder(node.left);
    stdout.write('${node.data} ');
    inorder(node.right);
  }

  void preorder(Node? node){
    if(node == null) return;

    stdout.write('${node.data} ');
    preorder(node.left);
    preorder(node.right);

  }

  void postorder(Node? node){
    if(node == null) return;

    postorder(node.left);
    postorder(node.right);
    stdout.write('${node.data} ');
  }

  void levelOrder(Node? node){
    if(node == null) return;

    List<Node?> queue = [];
    queue.add(node);

    while(queue.isNotEmpty){
      Node? current = queue.removeAt(0);

      stdout.write('${current!.data} ');

      if(current.left != null) queue.add(current.left);
      if(current.right != null) queue.add(current.right);
    }
  }
}


void main(){
  BinarySearchTree bst = BinarySearchTree();

  bst.insert(1);
  bst.insert(3003);
  bst.insert(3);
  bst.insert(2);
  bst.insert(10);
  bst.insert(55);
  bst.insert(100);

  print('\ninorder');
  bst.inorder(bst.root);

  print('\npreorder');
  bst.preorder(bst.root);

  print('\npostorder');
  bst.postorder(bst.root);

  print('\nlevel order');
  bst.levelOrder(bst.root);

  bst.delete(10);
  print('\nafter deleting');
  bst.inorder(bst.root);

  print('\nsearch 40 : ${bst.search(1)}');

  bst.update(55, 5000);
  print('\nupdate 10 -> 5000');
  bst.inorder(bst.root);


  print("\n bst is ${bst.isBst()}");
  print("clossest ${bst.findclosest(15)}");


  print('\nHeight of tree: ${bst.height(bst.root)}');
  
}