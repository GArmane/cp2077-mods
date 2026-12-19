module NoMorePounds.HubMenu

import NoMorePounds.ConversionUtils.FormatCarryCapacity

@wrapMethod(SubMenuPanelLogicController)
public func HandlePlayerMaxWeightUpdated(value: Int32, curInventoryWeight: Float) -> Void {
    wrappedMethod(value, curInventoryWeight);
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(curInventoryWeight, value));
}

@wrapMethod(SubMenuPanelLogicController)
public func HandlePlayerWeightUpdated(value: Float, maxWeight: Int32) -> Void {
    wrappedMethod(value, maxWeight);
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(value, maxWeight));
}

@wrapMethod(RadialSubMenuPanelLogicController)
public func HandlePlayerMaxWeightUpdated(value: Int32, curInventoryWeight: Float) -> Void {
    wrappedMethod(value, curInventoryWeight);
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(curInventoryWeight, value));
}

@wrapMethod(RadialSubMenuPanelLogicController)
public func HandlePlayerWeightUpdated(value: Float, maxWeight: Int32) -> Void {
    wrappedMethod(value, maxWeight);
    inkTextRef.SetText(this.m_weightValue, FormatCarryCapacity(value, maxWeight));
}
