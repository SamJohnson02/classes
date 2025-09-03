package a6;

public class Trial {

	public static void main(String[] args) {
		
		
		HashTable ht = new HashTable(13, true);

		ht.insert("cow");
		ht.insert("cows");
		ht.insert("cowss");
		ht.insert("cowsss");
		ht.insert("xx");
		ht.insert("zz");
		ht.insert("aa");
		ht.insert("gg");
		ht.insert("rr");

		
		
		System.out.println(ht.hashFunction("cow"));
		System.out.println(ht.hashFunction("cows"));
		System.out.println(ht.hashFunction("cowss"));
		System.out.println(ht.hashFunction("cowsss"));
		System.out.println(ht.hashFunction("xx"));
		System.out.println(ht.hashFunction("zz"));
		System.out.println(ht.hashFunction("aa"));
		System.out.println(ht.hashFunction("gg"));
		System.out.println(ht.hashFunction("rr"));

		
		ht.printAll();
		
	
	
	
	

	}

}
