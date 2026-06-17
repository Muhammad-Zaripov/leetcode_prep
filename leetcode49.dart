List<List<String>> groupAnagrams(List<String> strs) {
  final Map<String, List<String>> map = {};

  for (final word in strs) {
    final key = (word.split('')..sort()).join();

    map.putIfAbsent(key, () => []).add(word);
  }

  return map.values.toList();
}

void main() {
  final cases = [
    (input: ["eat", "tea", "tan", "ate", "nat", "bat"], label: 'Example 1'),
    (input: [""], label: 'Example 2'),
    (input: ["a"], label: 'Example 3'),
    (input: ["ab", "ba", "abc", "bca", "cab", "xyz"], label: 'Extra'),
  ];

  for (final c in cases) {
    final result = groupAnagrams(c.input);
    // Sort inner lists and outer list for deterministic comparison
    final sorted = result.map((g) => g..sort()).toList()
      ..sort((a, b) => a.first.compareTo(b.first));
    print('${c.label}: ${c.input}');
    print('  → $sorted\n');
  }
}
