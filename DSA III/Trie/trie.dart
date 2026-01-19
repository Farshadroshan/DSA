class TrieNode {
  Map<String, TrieNode> children = {};
  bool isfinished = false;
}

class Trie {
  TrieNode root = TrieNode();
  void insert(String word) {
    TrieNode node = root;
    for (var i = 0; i < word.length; i++) {
      String ch = word[i];
      if (!node.children.containsKey(ch)) {
        node.children[ch] = TrieNode();
      }
      node = node.children[ch]!;
    }
    node.isfinished = true;
  }

  bool search(String word) {
    TrieNode? node = getprf(word);
    return node != null && node.isfinished;
  }

  TrieNode? getprf(String word) {
    TrieNode node = root;
    for (var i = 0; i < word.length; i++) {
      String ch = word[i];
      if (!node.children.containsKey(ch)) {
        return null;
      }
      node = node.children[ch]!;
    }
    return node;
  }

  bool delete(String word) {
    return _deletenode(root, word, 0);
  }

  _deletenode(TrieNode node, String word, int index) {
    if (index == word.length) {
      if (!node.isfinished) {
        return false;
      }
      node.isfinished = false;
      return node.children.isEmpty;
    }
    String ch = word[index];
    if (!node.children.containsKey(ch)) {
      return false;
    }
    bool shoulddelete = _deletenode(node.children[ch]!, word, index + 1);
    if (shoulddelete) {
      node.children.remove(ch);
      return node.children.isEmpty && !node.isfinished;
    }
    return false;
  }

  String longestCommonPrefix() {
    TrieNode node = root;
    String prefix = "";

    while (node.children.length == 1 && !node.isfinished) {
      String nextChar = node.children.keys.first;
      prefix += nextChar;
      node = node.children[nextChar]!;
    }
    return prefix;
  }

         

   


  List<String> autocomplition(String prefix) {
    TrieNode? node = getNode(prefix);
    List<String> suggestion = [];
    if (node != null) {
      _find(node, prefix, suggestion);
    }
    return suggestion;
  }

  TrieNode? getNode(String word) {
    TrieNode node = root;
    for (var i = 0; i < word.length; i++) {
      String ch = word[i];
      if (!node.children.containsKey(ch)) {
        return null;
      }
      node = node.children[ch]!;
    }
    return node;
  }

  _find(TrieNode node, String prefix, List suggestion) {
    if (node.isfinished) {
      suggestion.add(prefix);
    }
    for(var key in node.children.keys){
      TrieNode childNode = node.children[key]!;
      _find(childNode, prefix + key, suggestion);
    }
  }
}

void main() {
  Trie node = Trie();
node.insert("apple");
node.insert("application");
node.insert("apply");
node.insert("app");

  print(node.search("apple"));
  print(node.delete("apple"));
  print(node.search("apple"));
  print(node.search("apply"));
  print(node.autocomplition("appl"));
  print(node.longestCommonPrefix());
 
}
