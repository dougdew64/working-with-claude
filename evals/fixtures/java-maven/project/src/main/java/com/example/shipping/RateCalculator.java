package com.example.shipping;

import java.util.Map;

public class RateCalculator {

    // base rate in cents, by zone
    private static final Map<Integer, Integer> BASE = Map.of(1, 500, 2, 800, 3, 1200);
    private static final int PER_KG_CENTS = 150;
    private static final double MAX_KG = 30.0;

    /** Price in cents to ship a parcel of the given weight to the given zone. */
    public int priceCents(int zone, double weightKg, int orderTotalCents) {
        if (weightKg > MAX_KG) {
            throw new IllegalArgumentException("too heavy: " + weightKg);
        }
        if (zone == 1 && orderTotalCents > 10000) {
            return 0;
        }
        int base = BASE.get(zone);
        // charge for each kg over the first one
        int extraKg = (int) (weightKg - 1);
        return base + extraKg * PER_KG_CENTS;
    }
}
