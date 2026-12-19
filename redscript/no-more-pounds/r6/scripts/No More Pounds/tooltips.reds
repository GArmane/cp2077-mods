module NoMorePounds.Tooltips

import NoMorePounds.ConversionUtils.{FormatToKilograms, PoundsToKilograms}

@wrapMethod(CyberdeckTooltip)
protected func UpdateWeight(weight: Float) -> Void {
    wrappedMethod(weight);
    inkTextRef.SetText(this.m_itemWeightText, FormatToKilograms(weight));
}

@wrapMethod(ItemTooltipController)
protected func UpdateWeight() -> Void {
    wrappedMethod();
    let itemData: wref<gameItemData> = InventoryItemData.GetGameItemData(this.m_data.inventoryItemData);
    // It writes weight values into this field despite its name. Yeah, WTF?
    inkTextRef.SetText(this.m_requireLevelText, FormatToKilograms(itemData.GetStatValueByType(gamedataStatType.Weight)));
}

@wrapMethod(ItemTooltipBottomModule)
public func Update(data: ref<MinimalItemTooltipData>) -> Void {
    wrappedMethod(data);
    inkTextRef.SetText(this.m_weightText, FormatToKilograms(data.weight));
}

@wrapMethod(ItemTooltipBottomModule)
private func UpdateWeightVisibility(data: wref<UIInventoryItem>) -> Void {
    wrappedMethod(data);
    inkTextRef.SetText(this.m_weightText, FormatToKilograms(data.GetWeight()));
}

@wrapMethod(NewItemTooltipBottomModule)
public func Update(data: ref<MinimalItemTooltipData>) -> Void {
    wrappedMethod(data);
    inkTextRef.SetText(this.m_weightText, FormatToKilograms(data.weight));
}

@wrapMethod(ItemTooltipStatController)
public func SetData(data: wref<UIInventoryItemStat>) -> Void {
    wrappedMethod(data);
    if Equals(data.Type, gamedataStatType.CarryCapacity) {
        let text: String = FormatToKilograms(data.Value);
        if data.GetProperties().DisplayPlus() && data.Value >= 0.0 {
            text = s"+\(text)";
        }
        inkTextRef.SetText(this.m_statValue, text);
    }
}

@wrapMethod(ItemTooltipStatController)
public func SetData(data: wref<UIInventoryItemStat>, comparisonData: wref<UIInventoryItemStatComparison>) -> Void {
    wrappedMethod(data, comparisonData);
    if IsDefined(comparisonData) && Equals(data.Type, gamedataStatType.CarryCapacity) {
        let properties: wref<UIItemStatProperties> = data.GetProperties();
        this.UpdateComparedValue(
            RoundMath(PoundsToKilograms(comparisonData.Value)),
            properties.DisplayPercent(),
            properties.DisplayPlus(),
            properties.InMeters(),
            properties.InSeconds(),
            properties.InSpeed()
        );
    }
}

@wrapMethod(NewItemTooltipBottomModule)
public func NEW_Update(data: wref<UIInventoryItem>, player: wref<PlayerPuppet>, m_overridePrice: Int32) -> Void {
    wrappedMethod(data, player, m_overridePrice);
    inkTextRef.SetText(this.m_weightText, FormatToKilograms(data.GetWeight()));
}
