package a3;

import java.util.Random;

public class Main {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		//Random rng = new Random();
		//int numElements = rng.nextInt(50);
		
		

		workingA1 sa = new workingA1(52);
		
		//SortableArray sa = new SortableArray(8000);	
	
		for(int i = 52; i > 0; i--) {
			Random rand = new Random();
			int x = rand.nextInt(100);
			sa.insert(x);
		}
		
		/*
		for(int i = 51; i > 0; i--) {
			sa.insert(i);
		}
		*/
		
		//sa.display();
		
		long startTime = System.nanoTime();
		sa.quickMedian();

		long endTime = System.nanoTime();
		long duration = (endTime - startTime);  
		
		System.out.println("Median: " + duration);

		long startTime2 = System.nanoTime();	
		sa.quickSort();
		long endTime2 = System.nanoTime();
		long duration2 = (endTime2 - startTime2);  
		
		System.out.println("Sort: " + duration2);
		
		
		
				
	}

}