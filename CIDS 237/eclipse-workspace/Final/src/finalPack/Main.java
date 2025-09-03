package finalPack;

public class Main {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		HashTable ht = new HashTable();
		
		ht.insert("cow");
		ht.insert("cows");
		ht.insert("cowss");
		ht.insert("cowsss");
		ht.insert("cowssss");
		ht.insert("cowsssss");
		
		System.out.println(ht.contains("cowsssss"));

		
		ht.printAll();
		
	}

}
