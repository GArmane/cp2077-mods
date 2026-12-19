// Carry weight in the Informative Healthbar HUD widget.
module NoMorePounds.InformativeHealthbarPatch

import NoMorePounds.ConversionUtils.FormatCarryCapacity

@if(ModuleExists("InformativeHealthbar"))
import InformativeHealthbar.InformativeHealthbarSettings

@if(ModuleExists("InformativeHealthbar"))
import InformativeHealthbar.IHWeightDisplayMode

@if(ModuleExists("InformativeHealthbar"))
@wrapMethod(healthbarWidgetGameController)
private func UpdateCarryWeightVanilla(t: Int32) -> Void {
    wrappedMethod(t);

    if Equals(this.m_ihSettings.showCarryWeight, false)
        || Equals(this.m_ihSettings.weightDisplay, 1)
        || !IsDefined(this.m_weightText) {
            return;
        }

        let player: ref<PlayerPuppet> = this.GetPlayerControlledObject() as PlayerPuppet;
    if !IsDefined(player) || player.IsReplacer() {
        return;
    }

    let blackboard: ref<IBlackboard> = GameInstance.GetBlackboardSystem(player.GetGame()).Get(GetAllBlackboardDefs().UI_PlayerStats);
    let weightMax: Int32 = blackboard.GetInt(GetAllBlackboardDefs().UI_PlayerStats.weightMax);
    if  weightMax <= 0 {
        return;
    }

    let currentWeight: Float = blackboard.GetFloat(GetAllBlackboardDefs().UI_PlayerStats.currentInventoryWeight);
    this.m_weightText.SetText(FormatCarryCapacity(currentWeight, weightMax));
}
