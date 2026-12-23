module NoMorePounds.Conversion

// Conversion factor: 1 HP = 0.7457 kW
public func HP_TO_KW_FACTOR() -> Float = 0.7457;
// Conversion factor: 1 lb = 0.45359237 kg
public func LB_TO_KG_FACTOR() -> Float = 0.45;

public func HorsepowerToKilowatts(hp: Float) -> Float {
    return hp * HP_TO_KW_FACTOR();
}

public func PoundsToKilograms(pounds: Float) -> Float {
    return pounds * LB_TO_KG_FACTOR();
}
