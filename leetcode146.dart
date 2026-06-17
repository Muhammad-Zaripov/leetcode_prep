class Node {
  int key;
  int val;
  Node? prev;
  Node? next;
  Node(this.key, this.val);
}

class LRUCache {
  final int capacity;
  final Map<int, Node> cache = {};
  final Node head = Node(-1, -1);
  final Node tail = Node(-1, -1);
  LRUCache(this.capacity) {
    head.next = tail;
    tail.prev = head;
  }
  int get(int key) {
    final node = cache[key];
    if (node == null) return -1;
    _moveToFront(node);
    return node.val;
  }

  void put(int key, int value) {
    final existing = cache[key];
    if (existing != null) {
      existing.val = value;
      _moveToFront(existing);
      return;
    }
    if (cache.length == capacity) {
      final lru = tail.prev!;
      _remove(lru);
      cache.remove(lru.key);
    }
    final node = Node(key, value);
    _insertFront(node);
    cache[key] = node;
  }

  void _remove(Node node) {
    node.prev!.next = node.next;
    node.next!.prev = node.prev;
  }

  void _insertFront(Node node) {
    node.next = head.next;
    node.prev = head;
    head.next!.prev = node;
    head.next = node;
  }

  void _moveToFront(Node node) {
    _remove(node);
    _insertFront(node);
  }
}

void main() {
  final lru = LRUCache(2);
  lru.put(1, 1);
  lru.put(2, 2);
  print('get(1) → ${lru.get(1)}');
  lru.put(3, 3);
  print('get(2) → ${lru.get(2)}');
  lru.put(4, 4);
  print('get(1) → ${lru.get(1)}');
  print('get(3) → ${lru.get(3)}');
  print('get(4) → ${lru.get(4)}');
  print('\n--- Edge cases ---');
  final c2 = LRUCache(2);
  c2.put(1, 10);
  c2.put(1, 20);
  print('updated get(1) → ${c2.get(1)}');
  final c3 = LRUCache(1);
  c3.put(1, 1);
  c3.put(2, 2);
  print('cap=1 get(1) → ${c3.get(1)}');
  print('cap=1 get(2) → ${c3.get(2)}');
}
