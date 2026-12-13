import Std

/- 《大理白族自治州民宿管理和促进条例》
大理白族自治州人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
-/

namespace LocalLaw.«云南省».«大理白族自治州».«大理白族自治州民宿管理和促进条例»

/- 原文
第二十三条　自治州、县（市）人民政府应当制定民宿发展扶持政策，落实国家有关旅游民宿基本要求和等级划分标准，对评定为国家等级旅游民宿的按照国家和省的有关规定给予奖励。
-/

/- 国家等级旅游民宿奖励。对评定为国家等级旅游民宿的，按照国家和省的有关规定给予奖励。 -/
def rankedRewardEligible (hasNationalRating meetsNationalRules meetsProvincialRules : Bool) :
    Prop :=
  hasNationalRating = true ∧ meetsNationalRules = true ∧ meetsProvincialRules = true

theorem rankedRewardRequiresApplicableRules (meetsNationalRules meetsProvincialRules : Bool) :
    rankedRewardEligible true meetsNationalRules meetsProvincialRules ↔
      meetsNationalRules = true ∧ meetsProvincialRules = true := by
  simp [rankedRewardEligible]

example : rankedRewardEligible true true true := by
  unfold rankedRewardEligible
  decide

example : ¬ rankedRewardEligible true true false := by
  unfold rankedRewardEligible
  decide

/- 原文
第三十二条　未经设立登记从事民宿经营活动的，由登记机关责令改正，没收违法所得；拒不改正的，处1万元以上10万元以下的罚款；情节严重的，依法责令关闭停业，并处10万元以上50万元以下的罚款。
-/

/- 未登记经营情节严重时的罚款金额。未经设立登记从事民宿经营活动，情节严重的，并处十万元以上五十万元以下的罚款。此处只建模该罚款分项，金额以元计。 -/
def seriousUnregisteredFine (operatesWithoutRegistration serious : Bool) (yuan : Nat) :
    Prop :=
  operatesWithoutRegistration = true ∧ serious = true ∧ 100000 ≤ yuan ∧ yuan ≤ 500000

theorem seriousUnregisteredFineIncludesEndpoints :
    seriousUnregisteredFine true true 100000 ∧ seriousUnregisteredFine true true 500000 := by
  unfold seriousUnregisteredFine
  decide

example : seriousUnregisteredFine true true 250000 := by
  unfold seriousUnregisteredFine
  decide

example : ¬ seriousUnregisteredFine true true 500001 := by
  unfold seriousUnregisteredFine
  decide

end LocalLaw.«云南省».«大理白族自治州».«大理白族自治州民宿管理和促进条例»


/- 《大理白族自治州民宿管理和促进条例》
大理白族自治州人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
-/

namespace LocalLaw.«云南省».«大理白族自治州».«大理白族自治州民宿管理和促进条例».Extra9

/- 原文
第九条　民宿应当按照国家标准、行业标准配置消防设施、器材，设置消防安全标志，接受消防安全检查，纳入消防监督管理。
-/

/- 民宿消防责任。民宿按国家、行业标准配置消防设备，设置消防安全标志，接受检查并纳入监督管理。 -/
def homestayFireSafetyCompliance (equipmentMeetsNationalAndIndustryStandards fireSafetySignsInstalled acceptsFireSafetyInspection includedInFireSafetyOversight : Bool) : Bool :=
  equipmentMeetsNationalAndIndustryStandards && fireSafetySignsInstalled && acceptsFireSafetyInspection && includedInFireSafetyOversight

theorem homestayFireSafetyComplianceIff (equipmentMeetsNationalAndIndustryStandards fireSafetySignsInstalled acceptsFireSafetyInspection includedInFireSafetyOversight : Bool) :
    homestayFireSafetyCompliance equipmentMeetsNationalAndIndustryStandards fireSafetySignsInstalled acceptsFireSafetyInspection includedInFireSafetyOversight = true ↔ equipmentMeetsNationalAndIndustryStandards = true ∧ fireSafetySignsInstalled = true ∧ acceptsFireSafetyInspection = true ∧ includedInFireSafetyOversight = true := by
  simp [homestayFireSafetyCompliance, Bool.and_eq_true, and_assoc]

example : homestayFireSafetyCompliance true true true true = true := by decide
example : homestayFireSafetyCompliance false true true true = false := by decide
example : homestayFireSafetyCompliance true false true true = false := by decide
example : homestayFireSafetyCompliance true true false true = false := by decide
example : homestayFireSafetyCompliance true true true false = false := by decide

end LocalLaw.«云南省».«大理白族自治州».«大理白族自治州民宿管理和促进条例».Extra9
