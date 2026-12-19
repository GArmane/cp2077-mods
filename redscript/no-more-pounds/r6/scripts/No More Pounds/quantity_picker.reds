// Quantity picker popup.
module NoMorePounds.QuantityPickerWeight

import NoMorePounds.ConversionUtils.FormatToKilograms

@wrapMethod(ItemQuantityPickerController)
protected func UpdateWeight() -> Void {
    wrappedMethod();
    inkTextRef.SetText(this.m_weightText, FormatToKilograms(this.m_itemWeight * Cast<Float>(this.m_choosenQuantity)));
}
