import java.util.Random;

public class RandomWalk implements MoveStrategy {
  @Override
  public Pair move(int x, int y, int dest_x, int dest_y, int speed) {
      Random rng = new Random();
      int newX = x - rng.nextInt(10) + rng.nextInt(10);
      int newY = y - rng.nextInt(10) + rng.nextInt(10);

      Pair p = new Pair();
      p.x = newX;
      p.y = newY;
      
      return p;

  }
}
