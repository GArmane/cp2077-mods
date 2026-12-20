module WeightYouDown.Core

import RedscriptConfigFramework.*

import WeightYouDown.Config.WYD_Config
import WeightYouDown.RCFProvider.WYD_RCFProvider
import WeightYouDown.Types.{WYD_GetModName, WYD_GetModNameString, WYD_GetModDescription}

public class WeightYouDown extends ScriptableSystem {
    private let m_config: ref<WYD_Config>;
    private let m_provider: ref<WYD_RCFProvider>;

    public static func Get() -> ref<WeightYouDown> = GameInstance
        .GetScriptableSystemsContainer(GetGameInstance())
        .Get(n"WeightYouDown.Core.WeightYouDown") as WeightYouDown;

    public static func GetConfig() -> ref<WYD_Config> {
        let system: ref<WeightYouDown> = WeightYouDown.Get();
        if !IsDefined(system) { return new WYD_Config(); }
        return system.m_config;
    }

    public func OnAttach() -> Void {
      this.m_config = new WYD_Config() as WYD_Config;
      this.m_provider = new WYD_RCFProvider();
    }
}
