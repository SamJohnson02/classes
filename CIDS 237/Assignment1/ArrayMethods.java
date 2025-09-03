
public class ArrayMethods {

	// Problem 1
		public static long[] merge(long[] array1, long[] array2) {

      // create new array
      long arr[] = new long[array1.length + array2.length];
      int i = 0;
      int j = 0;
      int k = 0;

      // find the smallest number and place it into the array in ascending order
      while ((i < array1.length) && (j < array2.length)) {
        if (array1[i] < array2[j]) {
          arr[k++] = array1[i++];
        } else if (array1[i] >= array2[j]) {
          arr[k++] = array2[j++];
        }
      }
      while (i < array1.length) {
        arr[k++] = array1[i++];
      }     
      while (j < array2.length) {
        arr[k++] = array2[j++];
      }

      //return new array
			return arr; 
		}
}