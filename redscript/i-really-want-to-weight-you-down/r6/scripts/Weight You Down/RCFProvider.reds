module WeightYouDown.RCFProvider

import RedscriptConfigFramework.*

public class WYD_RCFProvider extends DVRCF_Provider {
    private let m_gameInstance: GameInstance;

    public static func Create(gi: GameInstance) -> ref<WYD_RCFProvider>{
        let self = new WYD_RCFProvider();
        self.m_gameInstance = gi; // Go home, G.I.
        RedLogger.Log("weight-you-down", "CREATED");
        return self;
    }

    public func GetBool(key: String) -> Bool {
        // if Equals(key, "enabled") { return this.m_config.Get().enabled; }
        RedLogger.Log("weight-you-down", "GET BOOL");
        return false;
    }

    public func SetBool(key: String, value: Bool) -> Void {
        // if Equals(key, "enabled") { this.m_config.Get().enabled = value; }
        RedLogger.Log("weight-you-down", "SET BOOL");
    }

    public func GetInt(key: String) -> Int32 {
        // if Equals(key, "strength") { return this.m_config.Get().strength; }
        RedLogger.Log("weight-you-down", "GET INT");
        return 0;
    }

    public func SetInt(key: String, value: Int32) -> Void {
        // if Equals(key, "strength") { this.m_config.Get().strength = value; }
        RedLogger.Log("weight-you-down", "SET INT");
    }
}
