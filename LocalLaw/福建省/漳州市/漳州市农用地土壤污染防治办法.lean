import Std

/- 《漳州市农用地土壤污染防治办法》
漳州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市农用地土壤污染防治办法»

/- 原文
第六条　发挥供销合作社农用物资流通主渠道作用，引导农民通过供销合作社购买农用物资。
-/

/- 供销合作社流通。发挥供销合作社流通主渠道作用并引导农民通过该渠道购买 -/
def article6 (usesCooperativeAsMainChannel guidesFarmersToBuyThroughCooperatives : Bool) : Bool :=
  usesCooperativeAsMainChannel && guidesFarmersToBuyThroughCooperatives

theorem circulationProgramIncludesPurchasingGuidance (usesCooperativeAsMainChannel guidesFarmersToBuyThroughCooperatives : Bool)
    (h : article6 usesCooperativeAsMainChannel guidesFarmersToBuyThroughCooperatives = true) : guidesFarmersToBuyThroughCooperatives = true := by
  cases guidesFarmersToBuyThroughCooperatives <;> simp_all [article6]

example : article6 true true  = true := by decide
example : article6 true false  = false := by decide

/- 原文
第十五条　禁止向农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等。
-/

/- 超标污水污泥禁排。禁止向农用地排放污染物含量超标的污水污泥 -/
def article15 (toAgriculturalLand pollutantsExceedLimit isWastewaterOrSludge : Bool) : Bool :=
  toAgriculturalLand && pollutantsExceedLimit && isWastewaterOrSludge

theorem dischargeBanRequiresExcessPollutants (toAgriculturalLand pollutantsExceedLimit isWastewaterOrSludge : Bool)
    (h : article15 toAgriculturalLand pollutantsExceedLimit isWastewaterOrSludge = true) : pollutantsExceedLimit = true := by
  cases pollutantsExceedLimit <;> simp_all [article15, Bool.and_eq_true]

example : article15 true true true = true := by decide
example : article15 true false true = false := by decide

/- 原文
第二十条　农用地土壤修复活动应当优先采取不影响农业生产、不降低土壤生产功能的生物修复措施，阻断或者减少污染物在生态环境中的迁移转化和进入农作物食用部分，防止生态环境和农产品污染。
-/

/- 修复措施优先条件。优先措施须不影响农业生产且不降低土壤生产功能 -/
def article20 (agriculturalProductionUnaffected soilProductiveFunctionPreserved : Bool) : Bool :=
  agriculturalProductionUnaffected && soilProductiveFunctionPreserved

theorem priorityProductionCriteriaRequireSoilFunction (agriculturalProductionUnaffected soilProductiveFunctionPreserved : Bool)
    (h : article20 agriculturalProductionUnaffected soilProductiveFunctionPreserved = true) : soilProductiveFunctionPreserved = true := by
  cases soilProductiveFunctionPreserved <;> simp_all [article20]

example : article20 true true  = true := by decide
example : article20 true false  = false := by decide

/- 原文
第二十七条　本办法关于县（区）人民政府职责的规定，适用于市属开发区（投资区）管理委员会。
-/

/- 开发区和投资区。有关县区人民政府职责的规定适用于市属开发区或投资区管委会 -/
def article27 (municipalZoneCommittee countyGovernmentDuty : Bool) : Bool :=
  municipalZoneCommittee && countyGovernmentDuty

theorem extensionConcernsCountyGovernmentDuties (municipalZoneCommittee countyGovernmentDuty : Bool)
    (h : article27 municipalZoneCommittee countyGovernmentDuty = true) : countyGovernmentDuty = true := by
  cases countyGovernmentDuty <;> simp_all [article27]

example : article27 true true  = true := by decide
example : article27 true false  = false := by decide

/- 原文
第二十八条　本办法自2023年10月1日起施行。
-/

/- 施行日。以原文规定的施行日为起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article28Started (dateCode : Nat) : Bool :=
  decide (20231001 ≤ dateCode)

theorem originalCommencementBoundary :
    article28Started 20231001 = true ∧ article28Started 20230930 = false := by decide

example : article28Started 20231001 = true := by decide
example : article28Started 20230930 = false := by decide

end LocalLaw.«福建省».«漳州市».«漳州市农用地土壤污染防治办法»
