package linked;

public class MyLinkedList {

	private Node first;
	
	public void addFirst(int key, String value) {
		Node newNode = new Node();
		newNode.key = key;
		newNode.value = value;
		newNode.next = first;
		first = newNode;
	}
	
	public void deleteFirst() {
		if (!isEmpty())
			first = first.next;
	}
	
	public boolean isEmpty() {
		return first == null;
	}
	
	public String find(int key) {	
		Node current = first;	
		while (current != null) {		
			if (current.key == key)
				return current.value;	
			current = current.next;
		}
		return null;
	}
	
	public void addAfter(int targetKey, int key, String value) {
		Node current = first;
		while (current != null) {
			
			if (current.key == targetKey) 
				break;
			
			current = current.next;
		}
		
		//current references the node with the target key or null
		if (current == null) // targetKey not found
			return;
		
		Node newNode = new Node();
		newNode.key = key;
		newNode.value = value;
		
		newNode.next = current.next;
		current.next = newNode;
		
	}
	
	public void deleteKey(int targetKey) {
		Node previous = null;
		Node current = first;
		while (current != null) {
			
			if (current.key == targetKey) 
				break;
			
			previous = current;
			current = current.next;
		}
		
		if (current == null) // key not found
			return;
		
		if (previous == null) {// current is first node
			deleteFirst();
			return;
		}
		
		
		previous.next = current.next;
		
	}
	
	
	
	public int insert(int index) {
		
		return 0;
	}
	
	public void printList() {
		Node current = first;
		
		while (current != null) {
			System.out.println(current.key + ": " + current.value);
			current = current.next;
		}
		
	}
	
}
