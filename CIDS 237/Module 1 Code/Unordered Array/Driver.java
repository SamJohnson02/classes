
class Driver {
	public static void main(String[] args) {
		
		int maxSize = 100; // array size
		UnorderedArray arr; // reference to array
		arr = new UnorderedArray(maxSize); // create the array

		arr.insert(77); // insert 10 items
		arr.insert(99);
		arr.insert(44);
		arr.insert(55);
		arr.insert(22);
		arr.insert(88);
		arr.insert(11);
		arr.insert(00);  // 00 is just 0
		arr.insert(66);
		arr.insert(33);

		arr.display(); // display items

		int searchKey = 35; // search for item
		int idx = arr.find(searchKey);
		if (idx < arr.size())
			System.out.println("Found " + searchKey + " at index: " + idx);
		else
			System.out.println("Can't find " + searchKey);

		arr.delete(00); // delete 3 items
		arr.delete(55);
		arr.delete(99);

		arr.display(); // display items again
	} // end main()
} 
