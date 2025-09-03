package finalPack;

import java.util.LinkedList;

public class HashTable {
	// Throughout, assume key is a lowercase word containing only letter a to z
	final int arraySize = 10;
	LinkedList[] values = new LinkedList[arraySize];
	
	public HashTable() {
		// initialize each element of values to be a new linked list
		for (int i = 0; i < arraySize; i++)
			values[i] = new LinkedList();
	}
	
	private int hashFunction(String key) {
		int hashVal = 0;
		for (int i = 0; i < key.length(); i++) {
			int letter = key.charAt(i) - 96;
			hashVal = (hashVal*27 + letter) % arraySize;
		}
		return hashVal;
	}
	
	public void insert(String key) {
		int index = hashFunction(key);
		LinkedList list = values[index];
		if (!list.contains(key)) {
			list.add(key);
		}
	}
	
	// this is the search method
	public boolean contains(String key) {
		int index = hashFunction(key);
		LinkedList list = values[index];
		if (!list.contains(key)) {
			return false;
		}
		return true;
	}
	
	public void printAll() {

		for (int i = 0; i < values.length; i++) {
			System.out.println("values[" + i + "] = " + values[i]);
		}

	}
}
