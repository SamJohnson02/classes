package a3;

public class Queue {
	
	Deque deq;
		
	public Queue(int s) { // constructor
		deq = new Deque(s);
	}

	// --------------------------------------------------------------
	public void enqueue(int item) { // put item at rear of queue
		deq.insertRight(item);
	}

	// --------------------------------------------------------------
	public int dequeue() { // take item from front of queue
		return deq.removeLeft();
	}

	// --------------------------------------------------------------
	public int peek() { // peek at front of queue
		return deq.peekLeft();
	}

	// --------------------------------------------------------------
	public boolean isEmpty() { // true if queue is empty
		return deq.isEmpty();
	}

	// --------------------------------------------------------------
	public boolean isFull() { // true if queue is full
		return deq.isFull();
	}

	// --------------------------------------------------------------
	public int size() { // number of items in queue
		return deq.nItems;
	}
	// --------------------------------------------------------------
	
	
	@Override
	public String toString() { // return queue
		return deq.toString();
	}
} // end class QueueX
