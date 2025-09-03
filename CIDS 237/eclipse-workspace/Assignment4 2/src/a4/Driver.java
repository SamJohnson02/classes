package a4;

public class Driver {

	public static void main(String[] args) {
		
		DoublyLinkedList dll = new DoublyLinkedList();
		
		CircularList cl = new CircularList();
		
		cl.insert(10);
		cl.deleteKey(24);

		
		System.out.println(cl.toString());

	}

}
