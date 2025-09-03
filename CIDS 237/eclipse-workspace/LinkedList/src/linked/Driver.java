package linked;

public class Driver {

	public static void main(String[] args) {
		
		MyLinkedList ll = new MyLinkedList();
		
		ll.addFirst(3, "D");
		ll.addFirst(2, "C");
		ll.addFirst(1, "B");
		ll.addFirst(0, "A");
		
		ll.printList();
		
		String foundValue = ll.find(2);
		
		System.out.println("\n" + foundValue); 
		
	}

}
