import Std

/- 《太原市城市供水管理办法》
太原市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市供水管理办法»

/- 原文
第二十七条　居民用水应当抄表到户，计量收费。新建居民住宅应当在住宅单元的公共部位分户安装计量水表。
现有居民供水通过改造逐步实行水表出户、抄表到户。
-/

/- 新建居民住宅的分户计量。应在住宅单元公共部位分户安装计量水表。 -/
def newResidenceMetering (publicUnitArea individualMeters : Bool) : Bool :=
  publicUnitArea && individualMeters

theorem newResidenceMetering_iff (publicUnitArea individualMeters : Bool) :
    newResidenceMetering publicUnitArea individualMeters = true ↔
      publicUnitArea = true ∧ individualMeters = true := by
  cases publicUnitArea <;> cases individualMeters <;> decide

example : newResidenceMetering true true = true := by decide
example : newResidenceMetering true false = false := by decide
example : newResidenceMetering false true = false := by decide

/- 原文
第三十二条　二次供水设施外围三米内不得有污水管道，四米内不得有化粪池，十米内不得有渗水厕所、污水渗水坑、垃圾堆放点等污染源。
-/

/- 二次供水设施外围明确列举的污染源。以整厘米表示距离，分别检查污水管道、化粪池、渗水厕所、污水渗水坑和垃圾堆放点，按三米、四米、十米内不得存在处理。 -/
def waterSourceSpacing (sewer septic toilet pit waste : Nat) : Prop :=
  300 < sewer ∧ 400 < septic ∧ 1000 < toilet ∧ 1000 < pit ∧ 1000 < waste

theorem waterSourceSpacing_iff (sewer septic toilet pit waste : Nat)
    (hs : 300 < sewer) (ht : 400 < septic) :
    waterSourceSpacing sewer septic toilet pit waste ↔
      1000 < toilet ∧ 1000 < pit ∧ 1000 < waste := by
  constructor
  · intro h
    exact h.2.2
  · intro h
    exact ⟨hs, ht, h⟩

example : waterSourceSpacing 301 401 1001 1001 1001 := by
  unfold waterSourceSpacing
  decide

example : ¬ waterSourceSpacing 301 401 1001 1000 1001 := by
  unfold waterSourceSpacing
  decide

end LocalLaw.«山西省».«太原市».«太原市城市供水管理办法»


/- 《太原市城市供水管理办法》
太原市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市供水管理办法».Extra13

/- 原文
第十三条　城市供水工程建设资金以国家投资为主，并鼓励社会、企业和外商参与投资。
-/

/- 全文。城市供水工程以国家投资为主，鼓励社会、企业和外商参与。 -/
def urbanWaterProjectFunding13 (urbanWaterProject stateInvestmentPrimary socialFunds businessFunds foreignFunds : Bool) : Bool := urbanWaterProject && stateInvestmentPrimary && (socialFunds || businessFunds || foreignFunds)
theorem urbanWaterProjectFunding13Positive : urbanWaterProjectFunding13 true true false false true = true := rfl
example : urbanWaterProjectFunding13 true true false false true = true := rfl
example : urbanWaterProjectFunding13 true false false false true = false := rfl

/- 原文
第三十九条　在城市水源输水管道及其附属设施垂直面及两侧五十米内，城市配水管道及其附属设施垂直面及两侧各五米内，禁止爆破、挖坑取土、堆放垃圾、物料，修建建（构）筑物及其他危害供水设施安全的行为。
-/

/- 法定距离及禁令。水源输水设施两侧50米、配水设施两侧5米内禁止列举危害行为。 -/
def waterSafetyActivityBar39 (sourceTransfer listedHazard : Bool) (distance : Nat) : Bool :=
  listedHazard && decide (distance ≤ if sourceTransfer then 50 else 5)
theorem waterTransferLimit39 : waterSafetyActivityBar39 true true 50 = true := by decide
example : waterSafetyActivityBar39 false true 5 = true := by decide
example : waterSafetyActivityBar39 false true 6 = false := by decide
example : waterSafetyActivityBar39 true false 20 = false := by decide

end LocalLaw.«山西省».«太原市».«太原市城市供水管理办法».Extra13
