import 'dart:collection';

class Graph {
  Map<String, List<String>> adj = {};

  void addEdge(String u, String v) {
    adj.putIfAbsent(u, () => []).add(v);
    adj.putIfAbsent(v, () => []).add(u);
  }

  void printGraph() {
    adj.forEach((node, neighbors) {
      print('$node -> ${neighbors.join(', ')}');
    });
  }

  // BFS
  void bfs(String start) {
    Queue<String> queue = Queue();
    Set<String> visited = {start};
    queue.add(start);

    while (queue.isNotEmpty) {
      String node = queue.removeFirst();
      print(node);

      for (var neigh in adj[node]!) {
        if (visited.add(neigh)) {
          queue.add(neigh);
        }
      }
    }
  }

  // DFS
  Set<String> visitedDFS = {};

  void dfs(String node) { 
    if (visitedDFS.contains(node)) return;

    print(node);
    visitedDFS.add(node);

    for (var neigh in adj[node]!) {
      dfs(neigh);
    }
  }
}

List<String> shortestPath(Graph g, String start, String end) {
  Queue<String> queue = Queue();
  Map<String, String?> parent = {};
  Set<String> visited = {start};

  parent[start] = null;
  queue.add(start);

  while (queue.isNotEmpty) {
    String node = queue.removeFirst();

    if (node == end) break;

    for (String neigh in g.adj[node]!) {
      if (visited.add(neigh)) {
        parent[neigh] = node;
        queue.add(neigh);
      }
    }
  }

  List<String> path = [];
  String? curr = end;

  while (curr != null) {
    path.add(curr);
    curr = parent[curr];
  }

  return path.reversed.toList();
}

void main() {
  Graph g = Graph();

  g.addEdge("A", "B");
  g.addEdge("A", "C");
  g.addEdge("B", "D");
  g.addEdge("C", "D");
  g.addEdge("D", "E");

  print("Graph:");
  g.printGraph();

  print("\nBFS from A:");
  g.bfs("A");

  print("\nDFS from A:");
  g.visitedDFS.clear();
  g.dfs("A");

  print("\nShortest Path A → E:");
  print(shortestPath(g, "A", "E"));
}
