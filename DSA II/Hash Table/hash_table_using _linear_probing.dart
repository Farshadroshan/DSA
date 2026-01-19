
class HashTable<K, V> {
  int size;
  late List<List<dynamic>?> table;

  HashTable(this.size) {
    table = List.filled(size, null); // initialize with null values
  }

  int _hash(K key) {
    return key.hashCode % size; // simple hash function
  }

  void insert(K key, V value) {
    int index = _hash(key);
    int startIndex = index; // to detect full loop

    while (table[index] != null && table[index]![0] != key) {
      index = (index + 1) % size; // linear probing
      if (index == startIndex) {
        print("Hash Table is full, cannot insert ($key, $value)");
        return;
      }
    }

    table[index] = [key, value];
  }

  V? search(K key) {
    int index = _hash(key);
    int startIndex = index;

    while (table[index] != null) {
      if (table[index]![0] == key) {
        return table[index]![1];
      }
      index = (index + 1) % size;
      if (index == startIndex) break;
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
  HashTable<int, String> hashTable = HashTable(5);

  hashTable.insert(1, "Apple");
  hashTable.insert(6, "Banana"); // collision, goes to next index
  hashTable.insert(11, "Orange"); // collision, goes further
  hashTable.insert(3, "Grapes");
  hashTable.insert(8, "Mango");

  print("Hash Table:");
  hashTable.display();

  print("\nSearch for key 6: ${hashTable.search(6)}");
  print("Search for key 10: ${hashTable.search(10)}");
}
