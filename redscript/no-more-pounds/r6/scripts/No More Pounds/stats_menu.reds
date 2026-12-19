// Character stats screen.
module NoMorePounds.StatsMenu

import NoMorePounds.ConversionUtils.FormatToKilograms

@wrapMethod(StatsDetailViewController)
public func Setup(stat: script_ref<StatViewData>) -> Void {
    wrappedMethod(stat);
    if Equals(Deref(stat).type, gamedataStatType.CarryCapacity) {
        inkTextRef.SetText(this.m_StatValueRef, FormatToKilograms(Deref(stat).valueF));
    }
}
