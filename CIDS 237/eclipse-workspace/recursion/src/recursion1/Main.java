package recursion1;

public class Main {
	
	public static void main (String[] args) {
	}
	
	public static int find(int[] values, int target) {
		return recFind(values, target, 0 , values.length -1);
	}
	
	private static int recFind(int[] values, int target, int lowerBound, int upperBound) {
		
		if (lowerBound > upperBound)
			return -1;
		
		int middleIndex = (lowerBound + upperBound) / 2;
		if (values[middleIndex] == target)
			return middleIndex;
		else if (values[middleIndex] < target)
			return recFind(values, target, middleIndex + 1 , upperBound);
		else
			return recFind(values, target, lowerBound , middleIndex - 1);
	}

}
