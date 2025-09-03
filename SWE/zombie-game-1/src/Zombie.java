import java.awt.Graphics;

/**
 * Zombie is a class defining the data of a 
 * character in the game - a Zombie in particular.
 * <p>
 * Zombie implements {@link GraphicsUpdater}, which 
 * means a Zombie object can draw itself to a {@link Graphics} object.
 * <p>

 * @author Freddy Falcon
 * @version 1.0.0
 * @since 1.0
 */
class Zombie extends Sprite {	
	/**
	 * A Zombie constructor. 
	 *
	 * @param x
	 *            x-coordinate of a Zombie object.
	 * @param y
	 *            y-coordinate of a Zombie object.
	 * @param size
	 *            size of a Zombie object.
	 * @param speed
	 *            speed of a Zombie object.
	 * @param imagePath
	 *            path to an image file.
	 */
	Zombie(int x, int y){
    super(x, y, Settings.ZOMBIE_SIZE, Settings.ZOMBIE_SPEED, Settings.ZOMBIE_IMAGE);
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
	 * A method that uses a Zombie object's current 
	 * position, destination, and speed to calculate 
	 * a new (x, y) position for the Zombie object.
	 * <p>
	 * This method modifies the x and y fields of a Zombie object. 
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