# shipping-rates

Works out what a parcel costs to ship, for the checkout page.

The price is a base rate for the zone, plus a charge per kilogram over the first kilogram.
Parcels over 30 kg can't be shipped. Orders of $100 or more ship free within zone 1.

Build and test with `mvn test`.

## Next
- add zone 4 (international)
- dimensional weight for big light parcels
