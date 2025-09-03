package a3;

//import java.util.Arrays;

public class DeqWrap {

	private int maxSize;
	private int[] dequeArray;
	int left;
	int right;
	private int nItems;

	public DeqWrap(int size) { // constructor that lets you set the max deque size
		maxSize = size;
		dequeArray = new int[maxSize];
		left = 0;
		right = -1;
		nItems = 0;
	}

	public void insertRight(int item) {
		if (right == maxSize - 1) // deal with wraparound
			right = -1;
		dequeArray[++right] = item; // increment rear and insert
		nItems++; // one more item
	}

	public void insertLeft(int item) {
		if (left == 0)
			left = dequeArray.length;
		dequeArray[--left] = item; 
		nItems++;
	}

	public int removeRight() {
		if (nItems != 0) {
			int num = dequeArray[right];
			nItems--;
			right--;
			return num;
		}
		return 0;
	}

	public int removeLeft() {
		if (nItems != 0) {
			int num = dequeArray[left];
			nItems--; // no shift. move left pointer/// wrap around to the front of the array, use mod
			left++;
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
		String ret = "";
		
		for (int i = left; i != right; i++) {
			if (i == maxSize) // deal with wraparound
				i = 0;
			ret += dequeArray[i] + " ";
		}
		ret += dequeArray[right] + "\n";
		return ret;	
	}

}