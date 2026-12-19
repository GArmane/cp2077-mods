module NoMorePounds.Core.VendorMenu

import NoMorePounds.Conversion.PoundsToKilograms
import NoMorePounds.Formatter.FormatCarryCapacity

@wrapMethod(VendorHubMenuGameController)
protected cb func OnPlayerWeightUpdated(value: Float) -> Bool {
    let res: Bool = wrappedMethod(value);
    let capacity: Float = GameInstance
        .GetStatsSystem(this.m_player.GetGame())
        .GetStatValue(Cast<StatsObjectID>(this.m_player.GetEntityID()), gamedataStatType.CarryCapacity);

    let cur = PoundsToKilograms(this.m_player.m_curInventoryWeight);
    let cap = PoundsToKilograms(capacity);
    inkTextRef.SetText(this.m_playerWeightValue, FormatCarryCapacity(cur, cap));
    return res;
}
