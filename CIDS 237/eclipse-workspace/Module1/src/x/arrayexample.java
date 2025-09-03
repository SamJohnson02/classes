package x;

public class arrayexample {

	public static void main(String[] args) {
		
		int[] arr1 = new int[8];
		
		int[] arr2 = {1,2,3,4,5};
		
		System.out.println(arr1[3]);
		
		arr1[3] = 100;
		
		System.out.println(arr1[3]);
		
		arr1 = arr2; //shallow copy - 
		             //arr1 pointing to where arr2 is pointing
		
		for ( int i = 0; i < arr2.length; i++ ) {
			arr1[i] = arr2[i]; //deep copy
		}
		

	}

}
