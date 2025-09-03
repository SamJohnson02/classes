package a6;


public class HashTable {


	String values[];  // array to store string values
	boolean doubleHashing;  // whether or not to use double hashing

	public HashTable(int capacity) {
		this(capacity, false); // call the constructor below
	}

	public HashTable(int capacity, boolean doubleHashing) {
		values = new String[capacity];
		this.doubleHashing = doubleHashing; 
	}

	/*
	 * The main goal of the hashFunction is to convert the key (in this case a string)
	 * to an integer that can be used to index into the array.
	 */
	public int hashFunction(String key) {
		int hashVal = 0;
		int pow27 = 1;
		for (int i = key.length() - 1; i >= 0; i--) {
			int letter = key.charAt(i) - 96;
			hashVal += pow27 * letter;
			pow27 *= 27;
		}
		return hashVal % values.length;	
	}

	public int hashFunction2(String key) {
		int hashVal = 0;
		for (int i = 0; i < key.length(); i++) {
			int letter = key.charAt(i) - 96; 
			hashVal = (hashVal*27 + letter) % 7;  
		}
		return 7 - hashVal;
	}


	public boolean insert(String key) {
		if (!doubleHashing) {
			int val = hashFunction(key);

			if (values[val] == null) {
				values[val] = key; 
				return true;
			} else {
				int x = (val + 1) % values.length;
				while (x != val) {
					if (values[x] == null) {
						values[x] = key; 
						return true;
					}
					x = (x + 1) % values.length;
				}
			}
			return false;

		} else {
			int val = hashFunction(key);

			if (values[val] == null) {
				values[val] = key; 
				return true;
			} else {
				int dHash = hashFunction2(key);
				int x = (val + dHash) % values.length;
				while (x != val) {
					if (values[x] == null) {
						values[x] = key;
						return true;
					}
					x = (x + dHash) % values.length;
				}
			}
			return false;
		}
	}


	public boolean contains(String key) {
		if (!doubleHashing) {
			int val = hashFunction(key);

			if (values[val] == key) {
				return true;
			} else {
				int x = (val + 1) % values.length;
				while (x != val) {
					if (values[x] == key) {
						return true;
					}
					x = (x + 1) % values.length;
				}
			}
			return false;
		} else {
			int val = hashFunction(key);

			if (values[val] == key) {
				return true;
			} else {
				int dHash = hashFunction2(key);
				int x = (val + dHash) % values.length;
				while (x != val) {
					if (values[x] == key) {
						return true;
					}
					x = (x + dHash) % values.length;
				}
			}
			return false;
		}
	}


	public void printAll() {

		for (int i = 0; i < values.length; i++) {
			System.out.println("values[" + i + "] = " + values[i]);
		}

	}


	@Override
	public String toString() {
		StringBuilder ret = new StringBuilder();

		for (int i = 0; i < values.length; i++) {
			ret.append("values[" + i + "] = " + values[i] + "\n");
		}

		return ret.toString();
	}

}

