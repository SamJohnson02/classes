package a3;

public class Stack {
	
	Deque deq;

	public Stack(int s) { // constructor
		deq = new Deque(s);
	}

	// --------------------------------------------------------------
	public void push(int j) { // put item on top of stack
		deq.insertRight(j);
	}

	// --------------------------------------------------------------
	public int pop() { // take item from top of stack
		return deq.removeRight();	
	}

	// --------------------------------------------------------------
	public int peek() { // peek at top of stack
		return deq.peekRight();
	}

	// --------------------------------------------------------------
	public boolean isEmpty() { // true if stack is empty
		return deq.isEmpty();
	}

	// --------------------------------------------------------------
	public boolean isFull() { // true if stack is full
		return deq.isFull();
	}

	@Override
	public String toString() { // return stack
		return deq.toString();
	}
	// --------------------------------------------------------------
} // end class Stack
