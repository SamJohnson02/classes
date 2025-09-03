package unor;

public class Person {
	private String name;
	private double age;
	
	public Person(String name) {
		this.name = name;
	}
	
	public Person(String name, double age) {
		this(name);
		this.age = age;
	}
	
	public double getAge() {
		return age;
	}
	
	public String getName() {
		return name;
	}

}
