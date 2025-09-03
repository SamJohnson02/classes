import java.awt.*;
import java.io.File;
import java.io.IOException;
import javax.imageio.ImageIO;

public abstract class Sprite implements GraphicsUpdater {

  protected int x;
  protected int y;
  protected int dest_x;
  protected int dest_y;
  protected int size;
  protected int speed;
  protected Image image;

  public Sprite(int x, int y, int size, int speed, String imagePath) {

    this.size = size;
    this.speed = speed;

    try {
        image = ImageIO.read(new File(imagePath));
    } catch (IOException e) {
        System.out.println("Unable to load image file: " + imagePath);
    }

    setPos(x, y);
    setDest(x, y);

  }

  public void setPos(int x, int y) {
		this.x = x - getSize()/2;
		this.y = y - getSize()/2;
    System.out.println(this.x + this.y + "HI");
	}

  public Image getImage() {
    return image;
}

  public void setDest(int x, int y) {
      dest_x = x - size / 2;
      dest_y = y - size / 2;
  }

  public int getX() {
      return x;
  }

  public int getY() {
      return y;
  }

  public int getSize() {
      return size;
  }

  public void setSize(int size) {
      this.size = size;
  }

  public void setSpeed(int speed) {
      this.speed = speed;
  }

  public abstract void updatePosition();

}