package treePack;

public class BinarySearchTree {
	
	private Node root;
	
	public void insert(int key, String value) {
		Node newNode = new Node();
		newNode.key = key;
		newNode.value = value;
		
		if (root == null) {
			root = newNode;
			return;
		}
		
		Node current = root;
		Node parent = null;
		
		while (current != null) {
			if (current.key == newNode.key) {
				current.value = newNode.value;
				return;
			}
			else if (current.key > newNode.key) {
				parent = current;
				current = current.left;
			}
			else {
				parent = current;
				current = current.right;
			}
		}
		
		if (parent.key > newNode.key) {
			parent.left = newNode;
		}
		else {
			parent.right = newNode;
		}
		
		
	}
	
	public void delete(int key) {

		if (root == null)
			return;

		Node current = root;
		Node previous = null;
		while (current != null) {
			if (current.key < key) {
				previous = current;
				current = current.right;
			} else if (current.key > key) {
				previous = current;
				current = current.left;
			} else
				break;
		}
		
		if (current == null)
			return;

		// If we make it this far, we've found the key!!!

		// delete the node

		// Case 1: The node has no children.
		if (current.left == null && current.right == null) {
			if (current == root)
				root = null;
			else if (previous.left == current)
				previous.left = null;
			else if (previous.right == current)
				previous.right = null;
			return;
		}

		// Case 2: The node has one child.

		// if left child is null and so right child is non-null
		if (current.left == null) {
			if (current == root)
				root = current.right;
			else if (previous.left == current)
				previous.left = current.right;
			else if (previous.right == current)
				previous.right = current.right;
			return;
		}

		// if right child is null and so left child is non-null
		if (current.right == null) {
			if (current == root)
				root = current.left;
			else if (previous.left == current)
				previous.left = current.left;
			else if (previous.right == current)
				previous.right = current.left;
			return;
		}

		// Case 3: The node has two children.

		// go to the right subtree and find smallest key
		Node node = current.right;
		Node nodeParent = current;
		while (node.left != null) {
			nodeParent = node;
			node = node.left;
		}

		current.key = node.key;
		current.value = node.value;
		nodeParent.left = node.right;

	}
	
	public void print() {
		printHelper(root);
	}
	
	private void printHelper(Node current) {
		// print nodes recursively
		if (current == null)
			return;
		
		printHelper(current.left); //print left subtree
		System.out.println(current.key + ", " + current.value);
		printHelper(current.right);
	}
	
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

}
