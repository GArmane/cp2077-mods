// Shared conversion functions.
module NoMorePounds.ConversionUtils

// TODO: Make it configurable
public func PRECISION() -> Int32 = 2;
// Conversion factor: 1 HP = 0.7457 kW
public func HP_TO_KW_FACTOR() -> Float = 0.74;
// Conversion factor: 1 lb = 0.45359237 kg
public func LB_TO_KG_FACTOR() -> Float = 0.45;

public func HorsepowerToKilowatts(hp: Float) -> Float {
    return hp * HP_TO_KW_FACTOR();
}

public func PoundsToKilograms(pounds: Float) -> Float {
    return pounds * LB_TO_KG_FACTOR();
}

public func FormatToKilograms(pounds: Float) -> String {
    return s"\(FloatToStringPrec(PoundsToKilograms(pounds), PRECISION())) kg";
}

public func FormatCarryCapacity(currentPounds: Float, maxPounds: Float) -> String {
    let current: Float = PoundsToKilograms(currentPounds);
    let max: Float = PoundsToKilograms(maxPounds);
    return s"\(FloatToStringPrec(current, PRECISION())) / \(FloatToStringPrec(max, PRECISION())) kg";
}

public func FormatCarryCapacity(currentPounds: Float, maxPounds: Int32) -> String {
    return FormatCarryCapacity(currentPounds, Cast<Float>(maxPounds));
}
