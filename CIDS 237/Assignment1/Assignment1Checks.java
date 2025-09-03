import java.util.Arrays;
import java.util.Random;

public class Assignment1Checks {

	public static void checkProblem1() {
		int testCapacity1 = 7;
		int testCapacity2 = 13;
		
		long[] arr1 = new long[testCapacity1];
		long[] arr2 = new long[testCapacity2];
		long[] expected = new long[testCapacity1 + testCapacity2];
		
		Random rng = new Random();

		expected[0] = rng.nextInt(20);
		int j = 0, k = 0;
		
		if (rng.nextInt(expected.length / testCapacity1) == 0) 
			arr1[j++] = expected[0];
		else
			arr2[k++] = expected[0];
		
		for (int i = 1; i < expected.length;) {
			expected[i] = expected[i-1] + rng.nextInt(50);
			if (j < arr1.length && rng.nextInt(2) == 0) 
				arr1[j++] = expected[i++];
			else if (k < arr2.length)
				arr2[k++] = expected[i++];
		}
		
		long[] actual = ArrayMethods.merge(arr1, arr2);
		
		if (Arrays.equals(expected, actual)) {
			System.out.println("Problem 1 passed the check!");
		} else {
			System.out.println("Merge failed!");
			System.out.println("Expected: ");
			System.out.println("****************************\n");
			System.out.println(Arrays.toString(expected));
			System.out.println("\n****************************\n");

			System.out.println("Actual: ");
			System.out.println("****************************\n");
			System.out.println(Arrays.toString(actual));
			System.out.println("\n****************************\n\n");
		}
	}

	public static void checkInsert1() {
		int startCapacity = 2;
		int numElements = 11;
		int maxLong = 100;

		int finalCapacity = startCapacity;
		while (finalCapacity < numElements)
			finalCapacity += 1;

		long[] testData = new long[finalCapacity];
		Random rng = new Random();

		for (int i = 0; i < numElements; i++) {
			testData[i] = rng.nextInt(maxLong);
		}

		UnorderedArray actual = new UnorderedArray(startCapacity);

		for (int i = 0; i < numElements; i++) {
			actual.insert1(testData[i]);
		}

		String expected = "Capacity: " + testData.length + "\nElements: " + numElements + "\nContent:"
				+ Arrays.toString(testData);

		if (actual.toString().equals(expected))
			System.out.println("insert1 passed the check!");
		else {
			System.out.println("Resize failed for insert1!");
			System.out.println("Expected: ");
			System.out.println("****************************\n");
			System.out.println(expected);
			System.out.println("\n****************************\n\n");

			System.out.println("Actual: ");
			System.out.println("****************************\n");
			System.out.println(actual);
			System.out.println("\n****************************\n\n");
		}
	}

	public static void checkInsert2() {
		int startCapacity = 2;
		int numElements = 11;
		int maxLong = 100;

		int finalCapacity = startCapacity;
		while (finalCapacity < numElements)
			finalCapacity *= 2;

		long[] testData = new long[finalCapacity];
		Random rng = new Random();

		for (int i = 0; i < numElements; i++) {
			testData[i] = rng.nextInt(maxLong);
		}

		UnorderedArray actual = new UnorderedArray(startCapacity);

		for (int i = 0; i < numElements; i++) {
			actual.insert2(testData[i]);
		}

		String expected = "Capacity: " + testData.length + "\nElements: " + numElements + "\nContent:"
				+ Arrays.toString(testData);

		if (actual.toString().equals(expected))
			System.out.println("insert2 passed the check!");
		else {
			System.out.println("Resize failed for insert2!");
			System.out.println("Expected: ");
			System.out.println("****************************\n");
			System.out.println(expected);
			System.out.println("\n****************************\n\n");

			System.out.println("Actual: ");
			System.out.println("****************************\n");
			System.out.println(actual);
			System.out.println("\n****************************\n\n");
		}
	}
	
	public static void compareInsertRuntimes() {
		int startCapacity = 2;
		int numElements = 0;
		int maxNumElements = 10000;
		int step = 1000;
		int maxLong = 100;

		Random rng = new Random();

		System.out.printf("%20s, %20s, %20s%n", "Num. Elements", "Duration for insert1 (ms)",
				"Duration for insert2 (ms)");

		while (numElements <= maxNumElements) {
			long[] testData = new long[numElements];
			for (int i = 0; i < numElements; i++) {
				testData[i] = rng.nextInt(maxLong);
			}

			UnorderedArray array1 = new UnorderedArray(startCapacity);
			UnorderedArray array2 = new UnorderedArray(startCapacity);
			long startTime, endTime;
			double duration1, duration2;

			startTime = System.nanoTime();
			for (int i = 0; i < numElements; i++) {
				array1.insert2(testData[i]);
			}
			endTime = System.nanoTime();
			duration2 = (endTime - startTime) / 1000000f; // divide by 1000000 to get milliseconds.

			startTime = System.nanoTime();
			for (int i = 0; i < numElements; i++) {
				array2.insert1(testData[i]);
			}
			endTime = System.nanoTime();
			duration1 = (endTime - startTime) / 1000000f;

			System.out.printf("%20d, %20f, %20f%n", numElements, duration1, duration2);
			numElements += step;
		}
	}

	public static void checkProblem3() {
		int capacity = 20;
		int numElements = 15;
		int maxLong = 100;

		long[] testData = new long[capacity];
		Random rng = new Random();

		for (int i = 0; i < numElements; i++) {
			testData[i] = rng.nextInt(maxLong);
		}

		SortableArray actual = new SortableArray(capacity);

		for (int i = 0; i < numElements; i++) {
			actual.insert(testData[i]);
		}

		Arrays.sort(testData, 0, numElements);
		String expected = "Capacity: " + testData.length + "\nElements: " + numElements + "\nContent:"
				+ Arrays.toString(testData);

		actual.oddEvenSort();

		if (actual.toString().equals(expected))
			System.out.println("Problem 3 passed the check!");
		else {
			System.out.println("Resize failed!");
			System.out.println("Expected: ");
			System.out.println("****************************\n");
			System.out.println(expected);
			System.out.println("\n****************************\n\n");

			System.out.println("Actual: ");
			System.out.println("****************************\n");
			System.out.println(actual);
			System.out.println("\n****************************\n\n");
		}
	}

	public static void main(String[] args) {

		// Examples of calling the checks

		for (int i = 0; i < 100; i++) {
		// checkProblem1();
		
		// check each insert method for Problem 2
		// checkInsert1();
		// checkInsert2();
		
		// checkProblem3();

		// Once you have completed Problems 2 and 3, uncomment the call
		// to compareInsertRuntimes below. It will give you a table of runtimes
		// in milliseconds to help you compare the insert1 and insert2.
		// compareInsertRuntimes();
    }

	}

}
