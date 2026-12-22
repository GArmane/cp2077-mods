module NoMorePounds.Core.HubMenu

import NoMorePounds.Conversion.PoundsToKilograms
import NoMorePounds.Formatter.FormatCarryCapacity

@wrapMethod(RadialSubMenuPanelLogicController)
public func HandlePlayerWeightUpdated(value: Float, maxWeight: Int32) -> Void {
    wrappedMethod(value, maxWeight);

    let cur = PoundsToKilograms(value);
    let max = PoundsToKilograms(Cast<Float>(maxWeight));
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(cur, max));
}

@wrapMethod(RadialSubMenuPanelLogicController)
public func HandlePlayerMaxWeightUpdated(value: Int32, curInventoryWeight: Float) -> Void {
    wrappedMethod(value, curInventoryWeight);

    let cur = PoundsToKilograms(curInventoryWeight);
    let max = PoundsToKilograms(Cast<Float>(value));
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(cur, max));
}

@wrapMethod(SubMenuPanelLogicController)
public func HandlePlayerWeightUpdated(value: Float, maxWeight: Int32) -> Void {
    wrappedMethod(value, maxWeight);

    let cur = PoundsToKilograms(value);
    let max = PoundsToKilograms(Cast<Float>(maxWeight));
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(cur, max));
}

@wrapMethod(SubMenuPanelLogicController)
public func HandlePlayerMaxWeightUpdated(value: Int32, curInventoryWeight: Float) -> Void {
    wrappedMethod(value, curInventoryWeight);

    let cur = PoundsToKilograms(curInventoryWeight);
    let max = PoundsToKilograms(Cast<Float>(value));
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(cur, max));
}
