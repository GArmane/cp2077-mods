module WeightYouDown.Core

import RedscriptConfigFramework.*

import WeightYouDown.RCFProvider.WYD_RCFProvider

public class WeightYouDown extends ScriptableSystem {
    private let m_provider: ref<WYD_RCFProvider>;

    public static func Get() -> ref<WeightYouDown> = GameInstance
        .GetScriptableSystemsContainer(GetGameInstance())
        .Get(n"WeightYouDown.Core.WeightYouDown") as WeightYouDown;

    public func OnAttach() -> Void {
      this.m_provider = WYD_RCFProvider.Create(GetGameInstance());
    }
}
