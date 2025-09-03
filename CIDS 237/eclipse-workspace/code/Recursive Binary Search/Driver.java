
public class Driver {

	public static int find( long[] array, long searchKey ) {
		return recFind(array, searchKey, 0, array.length - 1);
	}
	
	public static int recFind( long[] array, long searchKey, int lowerBound, int upperBound ) {
		
		// can't find it
		if (lowerBound > upperBound) return array.length;
		
		int middle = (lowerBound + upperBound) / 2;
		// found it!
		if (array[middle] == searchKey) return middle;
		
		if (searchKey < array[middle]) 
			return recFind(array, searchKey, lowerBound, middle - 1);
		
		return recFind(array, searchKey, middle + 1, upperBound);
		
	}
	
	
	public static void main(String[] args) {
	
		long[] array = {11, 12, 22, 24, 45, 66, 76, 88, 99, 112, 322, 777};
		
		System.out.println(find(array, 112));
		
		
		
		
	} 
} 
