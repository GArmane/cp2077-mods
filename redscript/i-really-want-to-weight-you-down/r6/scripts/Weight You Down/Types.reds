module WeightYouDown.Types

public func WYD_GetModName() -> CName = n"WeightYouDown";
public func WYD_GetModNameString() -> String = "Weight You Down";
public func WYD_GetModDescription() -> String = "Configure player base carry weight and how much items weight you down.";

public enum WYD_PlayerCarryWeightMode {
    Off     = 0,
    Partial = 1,
    Full    = 2,
    Harsh   = 3
}
