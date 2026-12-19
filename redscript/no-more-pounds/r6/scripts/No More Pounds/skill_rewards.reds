// Skill progression.
module NoMorePounds.SkillRewards

import NoMorePounds.ConversionUtils.PoundsToKilograms

@wrapMethod(PlayerDevelopmentDataManager)
public func GetPassiveBonusDisplayData(proficiencyRecord: ref<Proficiency_Record>) -> array<ref<LevelRewardDisplayData>> {
    let rewards: array<ref<LevelRewardDisplayData>> = wrappedMethod(proficiencyRecord);
    if NotEquals(proficiencyRecord.Type(), gamedataProficiencyType.StrengthSkill) {
        return rewards;
    }

    for reward in rewards {
        if reward.level == 5 || reward.level == 25 {
            let params: ref<UILocalizationDataPackage> = reward.locPackage;
            if ArraySize(params.intValues) > 0 {
                params.intValues[0] = RoundMath(PoundsToKilograms(Cast<Float>(params.intValues[0])));
            }
            if ArraySize(params.floatValues) > 0 {
                params.floatValues[0] = Cast<Float>(RoundMath(PoundsToKilograms(params.floatValues[0])));
            }
            params.InvalidateTextParams();
        }
    }
    return rewards;
}
