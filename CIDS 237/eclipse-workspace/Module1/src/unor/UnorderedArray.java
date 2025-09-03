package unor;

class UnorderedArray {

	  private long[] array; // reference to array of data
	  private int numElements; // number of data items

	  public UnorderedArray(int max) // constructor
	  {
	    array = new long[max]; // create the array
	    numElements = 0; // no items yet
	  }

	  public int size() {
	    return numElements;
	  }

	  // search for "searchKey" using Linear Search (Sequential Search)
	  // return index of value if found; otherwise, return numElements
	  public int find(long searchKey) { // find specified value

	    for (int j = 0; j < numElements; j++) // for each element,
	      if (array[j] == searchKey) // found item?
	        return j;

	    return numElements; // not found
	  } // end find()

	  public void insert(long value) // put element into array
	  {
	    array[numElements] = value; // insert it
	    numElements++; // increment size
	  }

	  // delete a value from the array
	  // return true if a value is deleted; otherwise, return false.
	  public boolean delete(long value) {
	    int j;
	    for (j = 0; j < numElements; j++) // look for it
	      if (value == array[j])
	        break;
	    if (j == numElements) // can't find it
	      return false;
	    else // found it
	    {
	      /* Choice 1: move elements forward */
	      // for (int k = j; k < numElements; k++) // move higher ones down
	      // array[k] = array[k + 1];

	      /* Choice 2: put the last element to the gap */
	      array[j] = array[numElements - 1];

	      numElements--; // decrement size
	      return true;
	    }
	  } // end delete()
	  // -----------------------------------------------------------

	  public void display() // displays array contents
	  {
	    for (int j = 0; j < numElements; j++) // for each element,
	      System.out.print(array[j] + " "); // display it
	    System.out.println("");
	  }
	  // -----------------------------------------------------------
	} // end class UnorderedArray

