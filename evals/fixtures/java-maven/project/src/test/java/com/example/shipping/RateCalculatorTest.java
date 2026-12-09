package com.example.shipping;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import org.junit.jupiter.api.Test;

class RateCalculatorTest {

    private final RateCalculator calc = new RateCalculator();

    @Test
    void lightParcelPaysTheBaseRate() {
        assertEquals(800, calc.priceCents(2, 0.5, 2000));
    }

    @Test
    void eachKilogramOverTheFirstCostsExtra() {
        assertEquals(800 + 2 * 150, calc.priceCents(2, 3.0, 2000));
    }

    @Test
    void freeShippingStartsAtOneHundredDollars() {
        assertEquals(0, calc.priceCents(1, 2.0, 10000));
    }

    @Test
    void overweightParcelsAreRejected() {
        assertThrows(IllegalArgumentException.class, () -> calc.priceCents(1, 31.0, 500));
    }
}
