package a4;

public class CircularList {

	Node current = null;

	public void insert(int key) {

		Node newNode = new Node();
		newNode.key = key;

		if (isEmpty()) {
			current = newNode;
			newNode.next = current;
		}

		newNode.next = current.next;	
		current.next = newNode;
	}

	public void delete() {
		if (isEmpty()) return;
		Node lastAdded = current.next;
		current.next = current.next.next;
		lastAdded.next = null;
	}

	public Node find(int key) {
		Node checkedFirst = current;
		
		while (current.key != key) {
			step();
			if (current == checkedFirst) // prevents an infinite loop
				return null;
		}
		return current;
	}


	public void deleteKey(int key) {
		if (isEmpty()) return;

		Node checkedFirst = current;

		while (current.next.key != key) {
			step();
			if (current == checkedFirst) // prevents an infinite loop
				return;
		}
		Node nodeToDelete = current.next;
		current.next = current.next.next;
		nodeToDelete.next = null;
	}

	public void step() {
		if (isEmpty())
			return;
		
		current = current.next;
	}

	public Node peek() {
		if (isEmpty()) return null;
		return current;
	}

	public boolean isEmpty() {
		return current == null;
	}

	public String toString() {

		StringBuilder ret = new StringBuilder();

		if (isEmpty()) return "null";

		Node startingNode = current;

		ret.append(startingNode.key + " -> ");
		step();

		while (current != startingNode) {
			ret.append(current.key + " -> ");
			step();
		}
		return ret.toString();
	}

}