import { Person } from './Person.js';

class Main {
  static main() {
    console.log("--- Java-Like Programming in JS ---");
    let person = new Person("John", "Doe", 30);
    console.log(person.getAge());

    const student = new Student("Bob", "Dole", 65, 12345, "Math");
  }
}

Main.main();