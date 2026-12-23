// Carry weight in the Informative Healthbar HUD widget.
module NoMorePounds.Patches.InformativeHealthbar

import NoMorePounds.Conversion.PoundsToKilograms
import NoMorePounds.Formatter.FormatCarryCapacity

@if(ModuleExists("InformativeHealthbar"))
import InformativeHealthbar.InformativeHealthbarSettings

@if(ModuleExists("InformativeHealthbar"))
import InformativeHealthbar.IHWeightDisplayMode

@if(ModuleExists("FACCarryCapacity"))
import FACCarryCapacity.*

@if(ModuleExists("InformativeHealthbar"))
@replaceMethod(healthbarWidgetGameController)
private func UpdateCarryWeightVanilla(t: Int32) -> Void {
    let player = this.GetPlayerControlledObject() as PlayerPuppet;
    if !IsDefined(player) || player.IsReplacer() { return; }

    let blackboardStats = GameInstance
        .GetBlackboardSystem(player.GetGame())
        .Get(GetAllBlackboardDefs().UI_PlayerStats);
    if !IsDefined(blackboardStats) || !IsDefined(this.m_weightText) || !IsDefined(this.m_weightIcon) { return; }

    let maxWeight: Int32 = blackboardStats.GetInt(GetAllBlackboardDefs().UI_PlayerStats.weightMax);
    if  maxWeight <= 0 { return; }
    let currentWeight: Float = blackboardStats.GetFloat(GetAllBlackboardDefs().UI_PlayerStats.currentInventoryWeight);

    let weightString: String;
    if Equals(this.m_ihSettings.weightDisplay, IHWeightDisplayMode.Percentage) {
        let pct = RoundF((currentWeight / Cast<Float>(maxWeight)) * 100.0);
        weightString = IntToString(pct) + "%";
    } else {
        weightString = FormatCarryCapacity(PoundsToKilograms(currentWeight), PoundsToKilograms(Cast<Float>(maxWeight)));
    }

    // Update weight
    if NotEquals(this.m_cachedWeight, weightString) {
        this.m_weightText.SetText(weightString);
        this.m_cachedWeight = weightString;
    }

    // Update overweight status
    let isAlert = currentWeight >= Cast<Float>(maxWeight);
    if NotEquals(this.m_isOverweightCached, isAlert) || NotEquals(this.m_weightThemeCached, t) || !this.m_weightInit {
        if isAlert { this.m_weightText.BindProperty(n"tintColor", this.GetIHColor(n"Alert", t)); }
        else { this.m_weightText.BindProperty(n"tintColor", this.GetIHColor(n"CCText", t)); }
        this.m_isOverweightCached = isAlert;
        this.m_weightThemeCached = t;
        this.m_weightInit = true;
    }
}

@if(ModuleExists("InformativeHealthbar"))
@if(ModuleExists("FACCarryCapacity"))
@replaceMethod(healthbarWidgetGameController)
private func UpdateCarryWeightWidget(t: Int32) {
    let player = this.GetPlayerControlledObject() as PlayerPuppet;
    if !IsDefined(player) || player.IsReplacer() { return; }

    let container = GameInstance.GetScriptableSystemsContainer(player.GetGame());
    if !IsDefined(container) {
        this.UpdateCarryWeightVanilla(t);
        return;
    }

    // FACCarryCapacity Guards
    let faccSys = container.Get(n"FACCarryCapacity.FACCarryCapacitySystem") as FACCarryCapacitySystem;
    let faccConfig = FACCarryCapacityConfig.Get();
    if !IsDefined(faccSys) || !IsDefined(faccConfig) || !faccConfig.modON
    || !IsDefined(this.m_weightText) || !IsDefined(this.m_weightIcon) || !IsDefined(this.m_ihSettings) { return; }

    // Handle FACCarryCapacity conversion
    let gearCap = faccSys.GetCachedGearCapacity();
    let maxWeight = faccConfig.baseCarryCapacity + gearCap;
    if  maxWeight <= 0.0 { return; }

    let currentWeight = faccSys.GetCachedWeight();
    let weightString: String;

    if Equals(this.m_ihSettings.weightDisplay, IHWeightDisplayMode.Percentage) {
        let pct = RoundF((currentWeight / maxWeight) * 100.0);
        weightString = IntToString(pct) + "%";
    } else {
        weightString = FormatCarryCapacity(PoundsToKilograms(currentWeight), PoundsToKilograms(maxWeight));
    }

    if NotEquals(this.m_cachedWeight, weightString) {
        this.m_weightText.SetText(weightString);
        this.m_cachedWeight = weightString;
    }

    let loadTier = faccSys.GetCurrentLoadTier();
    let isAlert = loadTier > 0;
    if NotEquals(this.m_isOverweightCached, isAlert) || NotEquals(this.m_weightThemeCached, t) || !this.m_weightInit {
        if isAlert { this.m_weightText.BindProperty(n"tintColor", this.GetIHColor(n"Alert", t)); }
        else { this.m_weightText.BindProperty(n"tintColor", this.GetIHColor(n"CCText", t)); }
        this.m_isOverweightCached = isAlert;
        this.m_weightThemeCached = t;
        this.m_weightInit = true;
    }
}
