import 'dart:collection';

List<int> maxSlidingWindow(List<int> nums, int k) {
  final result = <int>[];
  final deque = Queue<int>();

  for (int i = 0; i < nums.length; i++) {
    if (deque.isNotEmpty && deque.first <= i - k) {
      deque.removeFirst();
    }

    while (deque.isNotEmpty && nums[deque.last] <= nums[i]) {
      deque.removeLast();
    }

    deque.addLast(i);

    if (i >= k - 1) {
      result.add(nums[deque.first]);
    }
  }

  return result;
}

void check(String label, List<int> nums, int k, List<int> expected) {
  final result = maxSlidingWindow(nums, k);
  final pass = result.toString() == expected.toString();
  print('$label');
  print('  nums=$nums  k=$k');
  print('  expected → $expected');
  print('  result   → $result');
  print('  ${pass ? "✓ PASS" : "✗ FAIL"}\n');
}

void main() {
  check('Example 1', [1, 3, -1, -3, 5, 3, 6, 7], 3, [3, 3, 5, 5, 6, 7]);

  check('Example 2 (single element)', [1], 1, [1]);

  check('All same', [2, 2, 2, 2], 2, [2, 2, 2]);

  check('Descending', [5, 4, 3, 2, 1], 3, [5, 4, 3]);

  check('Ascending', [1, 2, 3, 4, 5], 3, [3, 4, 5]);

  check('k == nums.length', [4, 1, 7, 3], 4, [7]);

  check('Negative numbers', [-7, -8, -9, -1, -3], 2, [-7, -8, -1, -1]);
}
