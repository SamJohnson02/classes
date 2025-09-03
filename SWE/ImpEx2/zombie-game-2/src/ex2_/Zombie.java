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
class Zombie extends Sprite
{	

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
		super(x, y, 
				Settings.ZOMBIE_SIZE, 
				Settings.ZOMBIE_SPEED, 
				Settings.ZOMBIE_IMAGE);
	}	
         	
}