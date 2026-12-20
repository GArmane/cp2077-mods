module WeightYouDown.RCFProvider

import RedscriptConfigFramework.*;
import Codeware.Localization.*;

import WeightYouDown.Config.WYD_Config;

public class WYD_RCFProvider extends DVRCF_Provider {
    private let m_gameInstance: GameInstance;
    private let m_config: wref<WYD_Config>;

    public func Init(gi: GameInstance, config: wref<WYD_Config>) -> Void {
        // Go home, G.I.
        this.m_gameInstance = gi;
        this.m_config = config;
    }

    public func GetBool(key: String) -> Bool {
        // if Equals(key, "enabled") { return this.m_config.Get().enabled; }
        return false;
    }

    public func SetBool(key: String, value: Bool) -> Void {
        // if Equals(key, "enabled") { this.m_config.Get().enabled = value; }
    }

    public func SetInt(key: String) -> Float {
        // if Equals(key, "strength") { return this.m_config.Get().strength; }
        return 0.0;
    }

    public func GetInt(key: String, value: Float) -> Void {
        // if Equals(key, "strength") { this.m_config.Get().strength = value; }
    }
}
