// Character stats screen.
module NoMorePounds.Core.StatsMenu

import NoMorePounds.Conversion.PoundsToKilograms
import NoMorePounds.Formatter.FormatToKilograms

@wrapMethod(StatsDetailViewController)
public func Setup(stat: script_ref<StatViewData>) -> Void {
    wrappedMethod(stat);


    if Equals(Deref(stat).type, gamedataStatType.CarryCapacity) {
        let kgs = PoundsToKilograms(Deref(stat).valueF);
        inkTextRef.SetText(this.m_StatValueRef, FormatToKilograms(kgs));
    }
}
