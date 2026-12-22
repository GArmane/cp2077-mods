// Quantity picker popup.
module NoMorePounds.Core.QuantityPickerWeight

import NoMorePounds.Conversion.PoundsToKilograms
import NoMorePounds.Formatter.FormatToKilograms

@wrapMethod(ItemQuantityPickerController)
protected func UpdateWeight() -> Void {
    wrappedMethod();

    let kgs = PoundsToKilograms(this.m_itemWeight * Cast<Float>(this.m_choosenQuantity));
    inkTextRef.SetText(this.m_weightText, FormatToKilograms(kgs));
}
