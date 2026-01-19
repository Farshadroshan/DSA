// Entry class to store key-value pairs
class Entry<K, V> {
  K key;
  V value;
  Entry(this.key, this.value);
}

// Hash Table with Chaining
class HashTable<K, V> {
  int size;
  late List<List<Entry<K, V>>> buckets;

  HashTable(this.size) {
    buckets = List.generate(size, (_) => []);
  }

  int hashFunction(K key) {
    return key.hashCode % size;
  }

  // Insert or update a key-value pair
  void insert(K key, V value) {
    int index = hashFunction(key);

    for (var entry in buckets[index]) {
      if (entry.key == key) {
        entry.value = value; // update value if key already exists
        return;
      }
    }

    buckets[index].add(Entry(key, value)); // otherwise add new entry
  }

  // Retrieve a value by key
  V? get(K key) {
    int index = hashFunction(key);

    for (var entry in buckets[index]) {
      if (entry.key == key) {
        return entry.value;
      }
    }
    return null; // not found
  }

  // Delete a key
  void delete(K key) {
    int index = hashFunction(key);
    buckets[index].removeWhere((entry) => entry.key == key);
  }

  // Display entire hash table
  display(){
        for(var i =0; i< buckets.length; i ++){
            for(var entry in buckets[i]){
                print("Bucket ${entry.key} ${entry.value} ");
            }
        }
    }
}

void main() {
  var hashTable = HashTable<int, String>(5);

  hashTable.insert(1, "One");
  hashTable.insert(2, "Two");
  hashTable.insert(6, "Six"); // collision with 1 if size=5
  hashTable.insert(11, "Eleven"); // collision with 1 again
  hashTable.insert(7, "Seven");

  print("Hash Table:");
  hashTable.display();

  print("Get Key 6: ${hashTable.get(6)}");
  
  print("Delete Key 2");
  hashTable.delete(2);
  hashTable.display();
}
