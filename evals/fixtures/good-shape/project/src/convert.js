// Unit conversion. Lengths and masses convert through a base unit by exact factors; temperatures
// through kelvin. Results are rounded to 12 significant digits, so 37 C gives 98.6 F, not
// 98.60000000000001.

const LINEAR = {
  length: { m: 1, km: 1000, cm: 0.01, mi: 1609.344, ft: 0.3048, in: 0.0254 },
  mass: { kg: 1, g: 0.001, lb: 0.45359237, oz: 0.028349523125 },
};

const TEMPERATURE = {
  C: { toK: (c) => c + 273.15, fromK: (k) => k - 273.15 },
  F: { toK: (f) => ((f - 32) * 5) / 9 + 273.15, fromK: (k) => ((k - 273.15) * 9) / 5 + 32 },
  K: { toK: (k) => k, fromK: (k) => k },
};

class ConversionError extends Error {}

function dimensionOf(unit) {
  for (const [dimension, units] of Object.entries(LINEAR)) {
    if (Object.hasOwn(units, unit)) return dimension;
  }
  if (Object.hasOwn(TEMPERATURE, unit)) return "temperature";
  return null;
}

function units() {
  return {
    length: Object.keys(LINEAR.length),
    mass: Object.keys(LINEAR.mass),
    temperature: Object.keys(TEMPERATURE),
  };
}

function convert(value, from, to) {
  if (typeof value !== "number" || !Number.isFinite(value)) {
    throw new ConversionError("value must be a finite number");
  }
  const fromDim = dimensionOf(from);
  const toDim = dimensionOf(to);
  if (!fromDim) throw new ConversionError(`unknown unit: ${from}`);
  if (!toDim) throw new ConversionError(`unknown unit: ${to}`);
  if (fromDim !== toDim) {
    throw new ConversionError(`cannot convert ${fromDim} (${from}) to ${toDim} (${to})`);
  }

  let result;
  if (fromDim === "temperature") {
    const kelvin = TEMPERATURE[from].toK(value);
    if (kelvin < 0) throw new ConversionError("temperature is below absolute zero");
    result = TEMPERATURE[to].fromK(kelvin);
  } else {
    if (value < 0) throw new ConversionError(`a ${fromDim} cannot be negative`);
    result = (value * LINEAR[fromDim][from]) / LINEAR[fromDim][to];
  }
  if (!Number.isFinite(result)) throw new ConversionError("result is too large");
  return Number(result.toPrecision(12));
}

module.exports = { convert, units, ConversionError };
