module NoMorePounds.Core.HubMenu

import NoMorePounds.Conversion.PoundsToKilograms
import NoMorePounds.Formatter.FormatCarryCapacity

private func ExactCarryCapacity(fallback: Int32) -> Float {
    let game = GetGameInstance();
    let player = GameInstance
        .GetPlayerSystem(game)
        .GetLocalPlayerControlledGameObject();
    // Should not ever happen
    if !IsDefined(player) { return Cast<Float>(fallback); }

    return GameInstance
        .GetStatsSystem(game)
        .GetStatValue(Cast<StatsObjectID>(player.GetEntityID()), gamedataStatType.CarryCapacity);
}

@wrapMethod(RadialSubMenuPanelLogicController)
public func HandlePlayerWeightUpdated(value: Float, maxWeight: Int32) -> Void {
    wrappedMethod(value, maxWeight);

    let cur = PoundsToKilograms(value);
    let max = PoundsToKilograms(ExactCarryCapacity(maxWeight));
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(cur, max));
}

@wrapMethod(RadialSubMenuPanelLogicController)
public func HandlePlayerMaxWeightUpdated(value: Int32, curInventoryWeight: Float) -> Void {
    wrappedMethod(value, curInventoryWeight);

    let cur = PoundsToKilograms(curInventoryWeight);
    let max = PoundsToKilograms(ExactCarryCapacity(value));
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(cur, max));
}

@wrapMethod(SubMenuPanelLogicController)
public func HandlePlayerWeightUpdated(value: Float, maxWeight: Int32) -> Void {
    wrappedMethod(value, maxWeight);

    let cur = PoundsToKilograms(value);
    let max = PoundsToKilograms(ExactCarryCapacity(maxWeight));
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(cur, max));
}

@wrapMethod(SubMenuPanelLogicController)
public func HandlePlayerMaxWeightUpdated(value: Int32, curInventoryWeight: Float) -> Void {
    wrappedMethod(value, curInventoryWeight);

    let cur = PoundsToKilograms(curInventoryWeight);
    let max = PoundsToKilograms(ExactCarryCapacity(value));
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(cur, max));
}
