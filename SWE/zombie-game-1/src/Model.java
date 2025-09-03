import java.awt.Graphics;
import java.util.*;

/**
 * Model is the class 
 * that manages all data about 
 * game characters.
 * <p>
 * This class implements GraphicsUpdater, which means that
 * it can be used to update a frame of animation.
 * <p>
 * Depends on:
 * <ul>
 * <li>{@link Zombie}
 * </ul>
 * 
 * @author Freddy Falcon
 * @version 1.0.0
 * @since 1.0
 */
public class Model implements GraphicsUpdater {	
	
	private final ArrayList<Sprite> sprite;

  private Sprite human;
	
	/**
	 * A Model constructor that creates a Zombie 
	 * with a random position. 
	 *
	 */
	public Model(int numSprite) {
		System.out.println("Model()");
		sprite = new ArrayList<>();

		for (int i = 0; i < numSprite; i++) {
      Random r = new Random();
			int x = r.nextInt(Settings.WIDTH);
			int y = r.nextInt(Settings.HEIGHT);
			Sprite s = new Zombie(x, y);
			sprite.add(s);
      System.out.println("Added sprite at x=" + x + ", y=" + y + ", type=" + s.getClass().getSimpleName());
		}

    for (int i = 0; i < numSprite; i++) {
      Random r = new Random();
			int x = r.nextInt(Settings.WIDTH);
			int y = r.nextInt(Settings.HEIGHT);
			Sprite s = new Werewolf(x, y);
			sprite.add(s);
      System.out.println("Added sprite at x=" + x + ", y=" + y + ", type=" + s.getClass().getSimpleName());
		}
	} 	

	/**
	 * A method that updates the {@link Graphics} object
	 * used by the view. The {@link Zombie} positions are also 
	 * updated when this method is called.
	 * 
 	 * @param g
	 *            A {@link Graphics} object reference. The model
	 *            can update a {@link Graphics} object with {@link Zombie} data.
	 */
	@Override
	public void update(Graphics g) {

      if (human != null) {
        int new_x = human.getX();
        int new_y = human.getY();

        for (int i = 0; i < sprite.size(); i++) {
          Sprite s = sprite.get(i);
          if (s != human) {
            s.setDest(new_x, new_y);
            
          }
        }
    }

    for (int i = 0; i < sprite.size(); i++) {
      Sprite s = sprite.get(i);
      s.updatePosition();
      s.update(g);
    }

    if (human != null) {
        human.updatePosition();
        human.update(g);
    }
	}
	
	/**
	 * A method for setting the (x, y) coordinates of a the characters 
	 * managed by the Model.
	 * 
 	 * @param x
	 *            the x-coordinate
	 * @param y
	 *            the y-coordinate
	 */
	public void setSpriteDestinations(int x, int y) {
    for (int i = 0; i < sprite.size(); i++) {
      if (human == null) {
        human = new Human(x, y);  // Create a new Human sprite
        sprite.add(human);         // Add the player to the list of sprites
        System.out.println("Player created at x=" + x + ", y=" + y);
      }
      Sprite s = sprite.get(i);
      s.setDest(x, y);
    }
	}

}