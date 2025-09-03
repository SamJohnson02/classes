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

import math.FloatComputations;

class FloatComputationsTests {

	@Test
	public final void testToString() {
		float a = 1.0f;
		float b = 0.9f;
		FloatComputations c = new FloatComputations(a, b);
	
		assert(c.toString().equals(" ( a: 1.00, b: 0.90 ) "));

	}

  @Test
  public final void testAdd() {
    float a = 100f;
    float b = 42f;
    FloatComputations c = new FloatComputations(a, b);
    assertEquals(a + b, c.add(), 10e-9);
  }
	
	@Test
	public final void testSubtract() {
		float a = 6.0f;
		float b = 0.0f;
		FloatComputations c = new FloatComputations(a, b);
		
		assertEquals(a - b, c.subtract(), 10e-9);
		
	}
	
	@Test
	public final void testDivide() {
		float a = 6.0f;
		float b = 3.0f;
		FloatComputations c = new FloatComputations(a, b);
		
		assertEquals(a / b, c.divide(), 10e-9);
		
	}
	
	
	@DisplayName("Should calculate the correct difference")
    @ParameterizedTest(name = "{index} => a={0}, b={1}")
    @CsvSource({
            "1.2, 1.2",
            "2.4, 3.6",
            "12.4, 3.6",
            "2.24, 33.6",
            "2.44, -23.6",
            "22.4, 123.6",
            "2.4, 23.6",
            "2.4, 12343.6",
            "1, 0.00000000006"
    })
	public final void testSubtractWithParameters(float a, float b) {
		FloatComputations comp = new FloatComputations(a, b);
		float result = comp.subtract();
		
		assertEquals(a - b, result, 1.0e-8);
	}
	
    @DisplayName("Should calculate the correct ratio")
    @ParameterizedTest(name = "{index} => a={0}, b={1}")
    @CsvFileSource(resources = "test-data.txt")
	public final void testDivideWithParameters(float a, float b) {
		FloatComputations comp = new FloatComputations(a, b);
		float result = comp.divide();
		
		assertEquals(a / b, result, 1.0e-8);
	}
	
	
	
}
