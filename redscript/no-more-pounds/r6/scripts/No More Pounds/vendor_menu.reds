module NoMorePounds.VendorMenu

import NoMorePounds.ConversionUtils.FormatCarryCapacity

@wrapMethod(VendorHubMenuGameController)
protected cb func OnPlayerWeightUpdated(value: Float) -> Bool {
    let res: Bool = wrappedMethod(value);
    let capacity: Float = GameInstance
        .GetStatsSystem(this.m_player.GetGame())
        .GetStatValue(Cast<StatsObjectID>(this.m_player.GetEntityID()), gamedataStatType.CarryCapacity);
    inkTextRef.SetText(this.m_playerWeightValue, FormatCarryCapacity(this.m_player.m_curInventoryWeight, capacity));
    return res;
}
