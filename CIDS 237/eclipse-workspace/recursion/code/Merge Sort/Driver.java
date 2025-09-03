public class Driver {

	public static void main(String[] args) {
		int maxSize = 100; // array size
		SortableArray arr = new SortableArray(maxSize); // create the array

		arr.insert(64); // insert items
		arr.insert(21);
		arr.insert(33);
		arr.insert(70);
		arr.insert(12);
		arr.insert(85);
		arr.insert(44);
		arr.insert(3);
		
		arr.display(); // display items

		long startTime = System.nanoTime();
		arr.mergeSort(); // merge sort the array
		
		long endTime = System.nanoTime();
		long duration = (endTime - startTime);  //divide by 1000000 to get milliseconds.
		
		arr.display(); // display items again
		
		System.out.println(duration);
		
	} // end main()

} 