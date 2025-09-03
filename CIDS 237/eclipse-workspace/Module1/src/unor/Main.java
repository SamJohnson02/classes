package unor;

public class Main {

	public static void main(String[] args) {
		// TODO Auto-generated method stub

		Solution s = new Solution();

		System.out.println(s.isValid("{{{}}})"));

	}

}

class SolutionX {
	public boolean isValid(String s) {
		char[] stack = new char[1000];

		for(int i = 0; i < s.length(); i++) {
			switch (s.charAt(i)) {
			case '{':
				stack[stack.length] = s.charAt(i);
				break;
			case '(':
				stack[stack.length] = s.charAt(i);
				break;
			case '[':
				stack[stack.length] = s.charAt(i);
				break;
			default:
				break;
			}

		}
		return false;
	}
}

class Solution {
    public boolean validPath(int n, int[][] edges, int source, int destination) {
        for (int i = 0; i < edges.length; i ++) {
        	if(edges[i][i] == source) {
        		
        	}
        }
		return false;
        
    }
}
