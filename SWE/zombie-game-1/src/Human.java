import java.awt.Graphics;

/**
 * Human is a class defining the data of a 
 * character in the game - a Human in particular.
 * <p>
 * Human implements {@link GraphicsUpdater}, which 
 * means a Human object can draw itself to a {@link Graphics} object.
 * <p>

 * @author Sam Johnson
 * @version 1.0.0
 * @since 1.0
 */
class Human extends Sprite {	
	/**
	 * A Human constructor. 
	 *
	 * @param x
	 *            x-coordinate of a Human object.
	 * @param y
	 *            y-coordinate of a Human object.
	 * @param size
	 *            size of a Human object.
	 * @param speed
	 *            speed of a Human object.
	 * @param imagePath
	 *            path to an image file.
	 */
	Human(int x, int y){
    super(x, y, Settings.HUMAN_SIZE, Settings.HUMAN_SPEED, Settings.HUMAN_IMAGE);
	}	

	/**
	 * Implementation of {@link GraphicsUpdater#update}. 
	 *
	 * @param g
	 *         The {@link Graphics} object to be modified.
	 */
	@Override
    public void update(Graphics g) {
		g.drawImage(image, x, y, size, size, null);
	}
	
	/**
	 * A method that uses a Human object's current 
	 * position, destination, and speed to calculate 
	 * a new (x, y) position for the Human object.
	 * <p>
	 * This method modifies the x and y fields of a Human object. 
	 *
	 */
  
  @Override
	public void updatePosition() {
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
	}

}