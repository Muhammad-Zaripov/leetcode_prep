class TreeNode {
  int val;
  TreeNode? left;
  TreeNode? right;
  TreeNode(this.val, [this.left, this.right]);
}

class Codec {
  static const String _null = '#';
  static const String _sep = ',';

  String serialize(TreeNode? root) {
    final buf = StringBuffer();
    _serializeDFS(root, buf);
    return buf.toString();
  }

  void _serializeDFS(TreeNode? node, StringBuffer buf) {
    if (buf.isNotEmpty) buf.write(_sep);

    if (node == null) {
      buf.write(_null);
      return;
    }

    buf.write(node.val);
    _serializeDFS(node.left, buf);
    _serializeDFS(node.right, buf);
  }

  TreeNode? deserialize(String data) {
    if (data.isEmpty) return null;
    final tokens = data.split(_sep);
    int i = 0;

    TreeNode? build() {
      if (i >= tokens.length || tokens[i] == _null) {
        i++;
        return null;
      }
      final node = TreeNode(int.parse(tokens[i++]));
      node.left = build();
      node.right = build();
      return node;
    }

    return build();
  }
}

List<int?> toList(TreeNode? root) {
  if (root == null) return [];
  final result = <int?>[];
  final queue = <TreeNode?>[root];
  while (queue.isNotEmpty) {
    final node = queue.removeAt(0);
    if (node == null) {
      result.add(null);
    } else {
      result.add(node.val);
      queue.add(node.left);
      queue.add(node.right);
    }
  }
  while (result.isNotEmpty && result.last == null) result.removeLast();
  return result;
}

void main() {
  final codec = Codec();

  final root1 = TreeNode(1, TreeNode(2), TreeNode(3, TreeNode(4), TreeNode(5)));

  final s1 = codec.serialize(root1);
  final d1 = codec.deserialize(s1);
  print('Example 1:');
  print('  serialized   → "$s1"');
  print('  deserialized → ${toList(d1)}');
  print(
    '  match        → ${toList(root1).toString() == toList(d1).toString()}\n',
  );

  final s2 = codec.serialize(null);
  final d2 = codec.deserialize(s2);
  print('Example 2 (empty):');
  print('  serialized   → "$s2"');
  print('  deserialized → ${toList(d2)}');
  print(
    '  match        → ${toList(null).toString() == toList(d2).toString()}\n',
  );

  final root3 = TreeNode(42);
  final s3 = codec.serialize(root3);
  final d3 = codec.deserialize(s3);
  print('Example 3 (single node):');
  print('  serialized   → "$s3"');
  print('  deserialized → ${toList(d3)}');
  print(
    '  match        → ${toList(root3).toString() == toList(d3).toString()}\n',
  );

  final root4 = TreeNode(1, TreeNode(2, null, TreeNode(3)));
  final s4 = codec.serialize(root4);
  final d4 = codec.deserialize(s4);
  print('Example 4 (left-skewed):');
  print('  serialized   → "$s4"');
  print('  deserialized → ${toList(d4)}');
  print(
    '  match        → ${toList(root4).toString() == toList(d4).toString()}',
  );
}
