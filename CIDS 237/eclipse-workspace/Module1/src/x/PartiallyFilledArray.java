package x;

public class PartiallyFilledArray {

	private int[] data;
	private int num_items;
	
	PartiallyFilledArray() {
		data = new int[10];
		num_items = 0;
	}
	
	public void add(int num) {
		data[num_items] = num;
		num_items++;
		// or -  data[num_items++] = num;
	}
	
	public String toString() {
		String ret = "";
		for (int i = 0; i < num_items; i++) {
			ret += data[i] + " ";
		}
		
		return ret;
	}
	
}
