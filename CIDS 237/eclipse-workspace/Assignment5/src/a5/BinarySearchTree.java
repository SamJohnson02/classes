package a5;

public class BinarySearchTree {

	private Node root;

	public int nodeCount() {
		return nodeCountHelper(root);
	}

	private int nodeCountHelper(Node current) {
		if (current == null) 
			return 0;

		int leftCount = nodeCountHelper(current.left);
		int rightCount = nodeCountHelper(current.right);
		return leftCount + rightCount + 1;
	}

	public int leafCountHelper(Node current) {
		if (current == null)
			return 0;

		int leftCount = leafCountHelper(current.left);
		int rightCount = leafCountHelper(current.right);

		if (current.left == null && current.right == null) 
			return leftCount + rightCount + 1;
		else 
			return leftCount + rightCount + 0;
	}

	public int leafCount() {
		return leafCountHelper(root);
	}


	public int heightHelper(Node current) {
		if (current == null)
			return 0;

		if (heightHelper(current.left) > heightHelper(current.right))
			return heightHelper(current.left) + 1; // left tree is bigger

		else 
			return heightHelper(current.right) + 1; // right tree is bigger or equal
	}

	public int height() {
		return heightHelper(root);
	}

	public void printLevel(int level) {
		printLevelHelper(root, level);
	}

	private void printLevelHelper(Node current, int level) {
		if (current == null)
			return;

		if (level == 0) 
			System.out.print(current.key + " ");
		else {
			printLevelHelper(current.left, level - 1);
			printLevelHelper(current.right, level - 1);
		}
	}

	public void insert(int key, String value) {
		if (root == null) {
			root = new Node();
			root.key = key;
			root.value = value;
			return;
		}

		insertHelper(root, key, value);

	}

	private void insertHelper(Node currentNode, int key, String value) {

		if (key < currentNode.key) {
			if (currentNode.left == null) {
				Node nodeToInsert = new Node();
				nodeToInsert.key = key;
				nodeToInsert.value = value;
				currentNode.left = nodeToInsert;
				return;
			}
			insertHelper(currentNode.left, key, value);

		} else {
			if (currentNode.right == null) {
				Node nodeToInsert = new Node();
				nodeToInsert.key = key;
				nodeToInsert.value = value;
				currentNode.right = nodeToInsert;
				return;
			}
			insertHelper(currentNode.right, key, value);
		}

	}

}

