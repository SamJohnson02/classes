package binary;

	public int find(long serachKey) {
		int lowerBound = 0;
		int upperBound = numElements-1;
		int currentIndex;
		
		while (true) {
			currentIndex = (lowerBound + upperBound) / 2;
			if (array[curretnIndex] == searchKey)
				return currentIndex;
			else if  (lowerBound > upperBound)
				return numElements;
			else
			{
				if (array[currentIndex] < searchKey)
					lowerBound = currentIndex + 1;
				else
					upperBound = currentIndex -1;
			}
		
	}

