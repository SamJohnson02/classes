package a3;

import java.util.Arrays;

public class WorkingDeq {

	private int maxSize;
	private int[] dequeArray;
	int left;
	int right;
	private int nItems;

	public WorkingDeq(int size) { // constructor that lets you set the max deque size
		maxSize = size;
		dequeArray = new int[maxSize];
		left = 0;
		right = -1;
		nItems = 0;
	}

	public void insertRight(int item) {
		dequeArray[nItems++] = item;
		right++;
	}

	public void insertLeft(int item) {
		for (int i = right; i >= 0 ; i--) {
			dequeArray[i + 1] = dequeArray[i]; 
		}
		dequeArray[0] = item;
		nItems++;
		right++;
	}

	public int removeRight() {
		int num = dequeArray[right];
		dequeArray[right] = 0;
		nItems--;
		right--;
		return num;
	}

	public int removeLeft() {
		if (nItems != 0) {
			int num = dequeArray[0];
			for (int i = 0; i <= right; i++) {
				dequeArray[i] = dequeArray[i+1];
			}
			nItems--; // no shift. move left pointer/// wrap around to the front of the array, use mod
			right--;
			return num;
		}
		return 0;
	}

	public int peekLeft() {
		return dequeArray[0];
	}

	public int peekRight() {
		return dequeArray[right];
	}

	public boolean isEmpty() {
		return (nItems == 0);
	}

	public boolean isFull() {
		return (nItems == maxSize);
	}

	@Override
	public String toString() { // returns the deque as a string
		String ret = Arrays.toString(dequeArray);
		return ret;
	}

}