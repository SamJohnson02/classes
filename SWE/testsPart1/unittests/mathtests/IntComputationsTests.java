package mathtests;

import static org.junit.jupiter.api.Assertions.*;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvFileSource;
import org.junit.jupiter.params.provider.CsvSource;

import math.IntComputations;

class IntComputationsTests {

	@Test
	public final void testToString() {
		int a = 1;
		int b = 0;
		IntComputations c = new IntComputations(a, b);
	
		assert(c.toString().equals(" ( a: 1, b: 0 ) "));
	}

  @Test
  public final void testAdd() {
    int a = 100;
    int b = 42;
    IntComputations c = new IntComputations(a, b);
    assertEquals(a + b, c.add());
  }
	
	@Test
	public final void testSubtract() {
		int a = 6;
		int b = 0;
		IntComputations c = new IntComputations(a, b);
		
		assertEquals(a - b, c.subtract());
		
	}
	
	@Test
	public final void testDivide() {
		int a = 6;
		int b = 3;
		IntComputations c = new IntComputations(a, b);
		
		assertEquals(a / b, c.divide());
		
	}
	
	
	@DisplayName("Should calculate the correct difference")
    @ParameterizedTest(name = "{index} => a={0}, b={1}")
    @CsvSource({
          "1, 1",
          "2, 3",
          "12, 3",
          "2, 33",
          "2, -23",
          "22, 123",
          "2, 23",
          "2, 12343",
          "1, 1"
    })
	public final void testSubtractWithParameters(int a, int b) {
		IntComputations comp = new IntComputations(a, b);
		int result = comp.subtract();
		
		assertEquals(a - b, result, 1.0e-8);
	}
	
    @DisplayName("Should calculate the correct ratio")
    @ParameterizedTest(name = "{index} => a={0}, b={1}")
    @CsvFileSource(resources = "test-data-ints.txt")
	public final void testDivideWithParameters(int a, int b) {
		IntComputations comp = new IntComputations(a, b);
		int result = comp.divide();
		
		assertEquals(a / b, result, 1.0e-8);
	}

  	// Test that an exception is thrown
	@Test
	public final void testDivideByZero1() {
		IntComputations c = new IntComputations(1, 0);
		
		try {
			  c.divide();
		} catch(ArithmeticException e) {
			  return;
		}
		fail();
	}

  // Test that an exception is thrown
	@Test
	public final void testDivideByZero2() {
		IntComputations c = new IntComputations(1, 0);
		
		// assertThrows is available in JUnit 5
		// we call c.divide() using a Lambda expression (this is available in Java 8 or above)
		assertThrows(ArithmeticException.class, () -> c.divide());
	}
	
}