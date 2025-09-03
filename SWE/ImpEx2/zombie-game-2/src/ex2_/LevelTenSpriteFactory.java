import java.util.Random;

public class LevelTenSpriteFactory implements SpriteFactory {

	private int zClassic1;
	private int zClassic2;
	private int zClassic3;
	private int zCheese1;
	private int zCheese2;
	private int zCheese3;
	private int wClassic1;
	private int wClassic2;
	private int wClassic3;
	private int wViking1;
	private int wViking2;
	private int wViking3;

	LevelTenSpriteFactory() {
		zClassic1 = 1;
		zClassic2 = 1;
		zClassic3 = 1;
		zCheese1 = 1;
		zCheese2 = 1;
		zCheese3 = 1;
		wClassic1 = 1;
		wClassic2 = 1;
		wClassic3 = 1;
		wViking1 = 1;
		wViking2 = 1;
		wViking3 = 1;
	}

	@Override
	public Sprite spawnNext() {

		Random r = new Random();
		int x = r.nextInt(Settings.WIDTH);
		int y = r.nextInt(Settings.HEIGHT);

		// Zombies
		if (zClassic1 > 0) {
			zClassic1--;
			Sprite z = new Zombie(x, y);
			z.setMoveStrategy(new Teleport());
			return z;
		}
		if (zClassic2 > 0) {
			zClassic2--;
			Sprite z = new Zombie(x, y);
			z.setMoveStrategy(new RandomWalk());
			return z;
		}
		if (zClassic3 > 0) {
			zClassic3--;
			Sprite z = new Zombie(x, y);
			z.setMoveStrategy(new SlowDumbChase());
			return z;
		}

		// Cheese Zombies
		if (zCheese1 > 0) {
			zCheese1--;
			Sprite z = new WithCheeseHat(new Zombie(x, y), -10, -130, -30);
			z.setMoveStrategy(new Teleport());
			return z;
		}
		if (zCheese2 > 0) {
			zCheese2--;
			Sprite z = new WithCheeseHat(new Zombie(x, y), -10, -130, -30);
			z.setMoveStrategy(new RandomWalk());
			return z;
		}
		if (zCheese3 > 0) {
			zCheese3--;
			Sprite z = new WithCheeseHat(new Zombie(x, y), -10, -130, -30);
			z.setMoveStrategy(new SlowDumbChase());
			return z;
		}

		// Werewolves
		if (wClassic1 > 0) {
			wClassic1--;
			Sprite w = new Werewolf(x, y);
			w.setMoveStrategy(new Teleport());
			return w;
		}
		if (wClassic2 > 0) {
			wClassic2--;
			Sprite w = new Werewolf(x, y);
			w.setMoveStrategy(new RandomWalk());
			return w;
		}
		if (wClassic3 > 0) {
			wClassic3--;
			Sprite w = new Werewolf(x, y);
			w.setMoveStrategy(new SlowDumbChase());
			return w;
		}

		// Viking Werewolves
		if (wViking1 > 0) {
			wViking1--;
			Sprite w = new WithVikingHat(new Werewolf(x, y), -10, -130, -30);
			w.setMoveStrategy(new Teleport());
			return w;
		}
		if (wViking2 > 0) {
			wViking2--;
			Sprite w = new WithVikingHat(new Werewolf(x, y), -10, -130, -30);
			w.setMoveStrategy(new RandomWalk());
			return w;
		}
		if (wViking3 > 0) {
			wViking3--;
			Sprite w = new WithVikingHat(new Werewolf(x, y), -10, -130, -30);
			w.setMoveStrategy(new SlowDumbChase());
			return w;
		}

		return null;
	}

	@Override
	public boolean hasNext() {
		return zCheese1 + zCheese2 + zCheese3 +
		       zClassic1 + zClassic2 + zClassic3 +
		       wClassic1 + wClassic2 + wClassic3 +
		       wViking1 + wViking2 + wViking3 != 0;
	}
}
