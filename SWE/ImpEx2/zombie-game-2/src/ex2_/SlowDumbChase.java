public class SlowDumbChase implements MoveStrategy {
  
  @Override
  public Pair move(int x, int y, int dest_x, int dest_y, int speed) {

    	if (x < dest_x) {
    		int min = dest_x - x < speed ? dest_x - x : speed; 
    		x += min;
    	} else if (x > dest_x) {
    		int min = x - dest_x < speed ? x - dest_x : speed; 
    		x -= min;
    	}
    	        
    	if (y < dest_y) {
    		int min = dest_y - y < speed ? dest_y - y : speed; 
    		y += min;
    	} else if (y > dest_y) {
    		int min = y - dest_y < speed ? y - dest_y : speed; 
    		y -= min;
    	}

      Pair p = new Pair();
      p.x = x;
      p.y = y;

      return p;
  }
}
