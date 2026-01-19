

class HashTable<K, V> {
  int size;
  late List<List<dynamic>?> table;

  HashTable(this.size) {
    table = List.filled(size, null);
  }

  int _hash(K key) {
    return key.hashCode % size;
  }

  void insert(K key, V value) {
    int index = _hash(key);
    int i = 0;

    while (table[(index + i * i) % size] != null && table[(index + i * i) % size]![0] != key) {
      i++;
      if (i == size) {
        print("Hash Table is full, cannot insert ($key, $value)");
        return;
      }
    }

    int finalIndex = (index + i * i) % size;
    table[finalIndex] = [key, value];
  }

  V? search(K key) {
    int index = _hash(key);
    int i = 0;

    while (table[(index + i * i) % size] != null) {
      if (table[(index + i * i) % size]![0] == key) {
        return table[(index + i * i) % size]![1];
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
  hashTable.insert(17, "Banana");  // collision with 10 → quadratic probing
  hashTable.insert(24, "Orange");  // collision with 10 & 17 → quadratic probing
  hashTable.insert(3, "Grapes");
  hashTable.insert(11, "Mango");

  print("Hash Table:");
  hashTable.display();

  print("\nSearch for key 17: ${hashTable.search(17)}");
  print("Search for key 50: ${hashTable.search(50)}");
}
