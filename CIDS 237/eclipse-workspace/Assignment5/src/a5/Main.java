package a5;

public class Main {

	public static void main(String[] args) {
		BinarySearchTree bst = new BinarySearchTree();
		BinarySearchTree bst2 = new BinarySearchTree();
		
		
		// 50, 70, 30, 80, 34, 32, 9, 47, and 18.
		
		bst.insert(50, null);
		bst.insert(70, null);
		bst.insert(30, null);
		bst.insert(80, null);
		bst.insert(34, null);
		bst.insert(32, null);
		bst.insert(9, null);
		bst.insert(47, null);
		bst.insert(18, null);
		
		System.out.println(bst.nodeCount());
		System.out.println(bst.leafCount());
		System.out.println(bst.height());
		
		System.out.println();
		bst.printLevel(0);
		System.out.println();
		bst.printLevel(1);
		System.out.println();
		bst.printLevel(2);
		System.out.println();
		bst.printLevel(3);



	}

}
