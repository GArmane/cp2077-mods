module NoMorePounds.Formatter

public func PRECISION() -> Int32 = 2;

public func FormatToKilograms(value: Float) -> String { return s"\(FloatToStringPrec(value, PRECISION())) kg"; }

public func FormatCarryCapacity(currentWeight: Float, maxWeight: Float, unit: String) -> String {
    let res = s"\(FloatToStringPrec(currentWeight, PRECISION())) / \(FloatToStringPrec(maxWeight, PRECISION()))";
    if Cast<Bool>(StrLen(unit)) {
        res = res + s" \(unit)";
    }
    return res;
}
public func FormatCarryCapacity(currentWeight: Float, maxWeight: Float) -> String {
    return FormatCarryCapacity(currentWeight, maxWeight, "");
}
