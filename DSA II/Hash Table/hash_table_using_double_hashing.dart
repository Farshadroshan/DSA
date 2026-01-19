class HashTable<K, V> {
  int size;
  late List<List<dynamic>?> table;

  HashTable(this.size) {
    table = List.filled(size, null);
  }

  // Primary hash function
  int _hash1(K key) {
    return key.hashCode % size;
  }

  // Secondary hash function (must not give 0)
  int _hash2(K key) {
    return 1 + (key.hashCode % (size - 1));
  }

  void insert(K key, V value) {
    int index = _hash1(key);
    int step = _hash2(key);
    int i = 0;

    while (table[(index + i * step) % size] != null &&
        table[(index + i * step) % size]![0] != key) {
      i++;
      if (i == size) {
        print("Hash Table is full, cannot insert ($key, $value)");
        return;
      }
    }

    int finalIndex = (index + i * step) % size;
    table[finalIndex] = [key, value];
  }

  V? search(K key) {
    int index = _hash1(key);
    int step = _hash2(key);
    int i = 0;

    while (table[(index + i * step) % size] != null) {
      if (table[(index + i * step) % size]![0] == key) {
        return table[(index + i * step) % size]![1];
      }
      i++;
      if (i == size) break;
    }
    return null;
  }

  void display() {
    for (int i = 0; i < size; i++) {
      if (table[i] != null) {
        print("Index $i -> Key: ${table[i]![0]}, Value: ${table[i]![1]}");
      } else {
        print("Index $i -> Empty");
      }
    }
  }
}

void main() {
  HashTable<int, String> hashTable = HashTable(7);

  hashTable.insert(10, "Apple");
  hashTable.insert(17, "Banana");  // collision with 10 → resolved using double hashing
  hashTable.insert(24, "Orange");  // collision with 10 & 17 → resolved using double hashing
  hashTable.insert(3, "Grapes");
  hashTable.insert(11, "Mango");

  print("Hash Table:");
  hashTable.display();

  print("\nSearch for key 17: ${hashTable.search(17)}");
  print("Search for key 50: ${hashTable.search(50)}");
}
