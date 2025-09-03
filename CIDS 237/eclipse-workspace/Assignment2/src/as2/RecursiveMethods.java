package as2;

public class RecursiveMethods {

	public static void printStars(int n) {
		if (n == 0) return;
		for (int i = 0; i < n; i++) {
			System.out.print("*");
		}
		System.out.println("");
		printStars(n - 1);
		for (int i = 0; i < n; i++) {
			System.out.print("*");
		}
		System.out.println("");
		return;
	}

	public static int power(int base, int exponent) {
		int value = base;
		if (exponent == 0) return 1;
		if (exponent == 1) return value;
		if (exponent % 2 == 1) {
			value = power((base * base), ((exponent - 1) / 2)) * base; // odd b * b^n/2 * b^n/2
		} else {
			value = power((base * base), (exponent / 2)); // even b^n/2 * b^n/2
		}
		return value;
	}

	public static void showMines(char[][] board, int row, int col) {
		if (isMine(board, row, col)) {
			// show all mines and mine counts
			for (int i = 0; i < board.length; i++) {
				for (int j = 0; j < board[i].length; j++) {
					if (board[i][j] != '*') {
						board[i][j] = Integer.toString(numAdjacentMines(board, i, j)).charAt(0);
					}
				}
			}
		} else {
			// call the recursive helper method, recShowMines.
			recShowMines(board, row ,col);
		}
	}

	private static void recShowMines(char[][] board, int row, int col) {
		// TODO: Implement the following algorithm using the helper methods
		// below.
		// If (r, c) is not a valid row and column, do nothing.
		// If (r, c) is not a covered cell, do nothing.
		// If the cell at (r, c) is a mine, do nothing.
		// at this point row, col is not a mine
		// count the number of adjacent cells that contain mines.
		// Show the mine count instead of a covered cell at (r, c).
		// If the mine count is zero, do steps 1 - 6 for cells at (r-1, c), (r+1,
		// c), (r, c-1), (r, c+1), (r-1, c-1), (r-1, c+1), (r+1, c-1), and (r+1, c+1).
		if (!onBoard(board, row, col)) return;
		if (!isCovered(board, row, col)) return;
		if (isMine(board, row, col)) return;

		int numMines = numAdjacentMines(board, row, col);

		if (numMines == 0) {
			board[row][col] = '0';
			
			// show mine count for all tiles next 
			for (int i = -1; i < 2; i++) {
				for (int j = -1; j < 2; j++) {
					recShowMines(board, row-i, col-j);
				}
			}
		} else {
			board[row][col] = Integer.toString(numMines).charAt(0);
		}
	}

	private static boolean onBoard(char[][] board, int row, int col) {
		return (row >= 0 && row < board.length && col >=0 && col <
				board[row].length);
	}

	private static boolean isCovered(char[][] board, int row, int col) {
		return onBoard(board, row, col) && board[row][col] == '-';
	}

	private static boolean isMine(char[][] board, int row, int col) {
		return onBoard(board, row, col) && board[row][col] == '*';
	}

	private static int numAdjacentMines(char[][] board, int row, int col) {
		int count = 0;
		for (int i = -1; i < 2; i++)
			for (int j = -1; j < 2; j++)
				if (!(i == 0 && j == 0) && isMine(board, row-i, col-j))
					count++;
		return count;
	}
}