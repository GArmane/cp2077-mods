module WeightYouDown.Consumables

public class ConsumableWeightTweak extends ScriptableTweak {
    protected cb func OnApply() -> Void {
        this.CreateModifier(t"ConsumableWeight.Food", 1.0);
        this.CreateModifier(t"ConsumableWeight.Drink", 1.0);
        this.CreateModifier(t"ConsumableWeight.Alcohol", 1.5);
        this.CreateModifier(t"ConsumableWeight.LongLasting", 2.0);

        for record in TweakDBInterface.GetRecords(n"ConsumableItem_Record") {
            let item = record as Item_Record;
            let modifier: TweakDBID = this.GetModifier(item);
            if TDBID.IsValid(modifier) {
                let path: TweakDBID = item.GetID() + t".statModifiers";
                let modifiers: array<TweakDBID> = FromVariant<array<TweakDBID>>(TweakDBInterface.GetFlat(path));
                ArrayPush(modifiers, modifier);
                TweakDBManager.SetFlat(path, ToVariant(modifiers));
                TweakDBManager.UpdateRecord(item.GetID());
            }
        }
    }

    private func GetModifier(item: ref<Item_Record>) -> TweakDBID {
        let type: gamedataItemType = item.ItemType().Type();
        if Equals(type, gamedataItemType.Con_Inhaler) || Equals(type, gamedataItemType.Con_Injector) { return t""; }
        if Equals(type, gamedataItemType.Con_LongLasting) { return t"ConsumableWeight.LongLasting"; }
        if item.TagsContains(n"Alcohol") { return t"ConsumableWeight.Alcohol"; }
        if item.TagsContains(n"Drink") { return t"ConsumableWeight.Drink"; }
        if item.TagsContains(n"Food") { return t"ConsumableWeight.Food"; }
        return t"";
    }

    private func CreateModifier(id: TweakDBID, weight: Float) -> Void {
        TweakDBManager.CreateRecord(id, n"ConstantStatModifier_Record");
        TweakDBManager.SetFlat(id + t".statType", ToVariant(t"BaseStats.Weight"));
        TweakDBManager.SetFlat(id + t".modifierType", ToVariant(n"Additive"));
        TweakDBManager.SetFlat(id + t".value", ToVariant(weight));
        TweakDBManager.UpdateRecord(id);
    }
}
