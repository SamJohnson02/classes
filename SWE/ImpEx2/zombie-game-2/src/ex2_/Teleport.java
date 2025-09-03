import java.util.Random;

public class Teleport implements MoveStrategy {

    public long lastTeleportTime = System.currentTimeMillis();
    public int t_time = 1000;
    public final Random rand = new Random();

    @Override
    public Pair move(int x, int y, int dest_x, int dest_y, int speed) {
        long currentTime = System.currentTimeMillis();
        Pair p = new Pair();

        if (currentTime - lastTeleportTime >= t_time) {
            p.x = rand.nextInt(Settings.WIDTH);  
            p.y = rand.nextInt(Settings.HEIGHT); 
            lastTeleportTime = currentTime;
        } else {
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

            p.x = x;
            p.y = y;
        }

        return p;
    }
}
