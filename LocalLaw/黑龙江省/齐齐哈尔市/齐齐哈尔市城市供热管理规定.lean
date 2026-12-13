import Std

/- 《齐齐哈尔市城市供热管理规定》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2017-08-30，施行日 2017-08-30
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城市供热管理规定»

/- 原文
第十二条　热用户办理供热合同更名的，原热用户应当在办理更名手续前，与供热单位结清热费。
-/

/- 供热合同更名时原用户的结费义务。更名前应由原热用户向供热单位结清热费。 -/
def heatRenameCompliant (isRename settledByFormerUserWithSupplier : Bool)
    (settlementDay renameDay : Nat) : Prop :=
  isRename = true → settledByFormerUserWithSupplier = true ∧ settlementDay < renameDay

theorem settlementMustPrecedeRename (paid : Bool) (settled renamed : Nat)
    (late : renamed ≤ settled) : ¬ heatRenameCompliant true paid settled renamed := by
  intro compliant
  exact (Nat.not_lt_of_ge late) (compliant rfl).2

example : heatRenameCompliant true true 3 4 := by
  unfold heatRenameCompliant
  decide

example : ¬ heatRenameCompliant true true 4 4 := by
  unfold heatRenameCompliant
  decide

/- 原文
第十九条　有供热设施的阁楼、地下室，顶板下表面与地面的净高在1.2米（不含1.2米）以下的，不计算建筑面积；净高在1.2米（含1.2米）以上，2.1米（不含2.1米）以下的，按照建筑面积的二分之一计算；净高在2.1米（含2.1米）以上的，全部计入建筑面积。
-/

/- 有供热设施的阁楼、地下室的面积折算。用毫米表示净高，以半单位计表示折算比例，三个区间分别取 0、1、2。 -/
def heatedSpaceAreaHalfUnits (clearanceMm : Nat) : Nat :=
  if clearanceMm < 1200 then 0 else if clearanceMm < 2100 then 1 else 2

theorem intermediateClearanceCountsHalf (clearanceMm : Nat)
    (lower : 1200 ≤ clearanceMm) (upper : clearanceMm < 2100) :
    heatedSpaceAreaHalfUnits clearanceMm = 1 := by
  simp [heatedSpaceAreaHalfUnits, Nat.not_lt_of_ge lower, upper]

example : heatedSpaceAreaHalfUnits 1200 = 1 := by decide
example : heatedSpaceAreaHalfUnits 1199 ≠ 1 := by decide
example : heatedSpaceAreaHalfUnits 2100 = 2 := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城市供热管理规定»


/- 《齐齐哈尔市城市供热管理规定》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2017-08-30，施行日 2017-08-30
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城市供热管理规定».Extra3

/- 原文
第三条　城市供热应当遵循"统一规划、属地管理、安全运营、规范服务、保证质量、节能环保"的原则。
-/

/- 城市供热原则中非安全操作部分。城市供热遵循统一规划、属地管理、规范服务、保证质量及节能环保原则。 -/
def heatingPrinciples (unifiedPlanning localManagement standardService qualityAssurance energySaving environmentalProtection : Bool) : Bool :=
  unifiedPlanning && localManagement && standardService && qualityAssurance && energySaving && environmentalProtection

theorem heatingPrinciplesTogether (unifiedPlanning localManagement standardService qualityAssurance energySaving environmentalProtection : Bool) :
    heatingPrinciples unifiedPlanning localManagement standardService qualityAssurance energySaving environmentalProtection = true ↔ unifiedPlanning = true ∧ localManagement = true ∧ standardService = true ∧ qualityAssurance = true ∧ energySaving = true ∧ environmentalProtection = true := by
  simp [heatingPrinciples, Bool.and_eq_true, and_assoc]

example : heatingPrinciples true true true true true true = true := by decide
example : heatingPrinciples true true true true true false = false := by decide

/- 原文
第十一条　本市供热的起止时间为当年10月15日至次年4月15日。
-/

/- 本市跨年度供热起止日期。按月日排序，10月15日开始，次年4月15日结束。 -/
def heatingDate (seasonYear year month day : Nat) : Bool :=
  let monthDay := month * 100 + day
  decide ((year = seasonYear ∧ 1015 ≤ monthDay) ∨
    (year = seasonYear + 1 ∧ monthDay ≤ 415))

theorem heatingEndpointsIncluded (seasonYear : Nat) :
    heatingDate seasonYear seasonYear 10 15 = true ∧
      heatingDate seasonYear (seasonYear + 1) 4 15 = true := by
  simp [heatingDate]

example : heatingDate 2020 2021 4 15 = true := by decide
example : heatingDate 2020 2020 10 14 = false := by decide
example : heatingDate 2020 2021 4 16 = false := by decide

/- 原文
第十八条　未实行热计量收费的房屋，层高超过3.2米的，每超过0.1米，加收基本热价的3%。文化、教育、体育以及保护建筑等公共事业性建筑加收至100%为上限。
-/

/- 未实行热计量收费且层高在整分米刻度的房屋。以32分米为基准，每多1分米加收基本热价的3%；公共事业性建筑加收上限为100%。 -/
def heatingSurchargePercent (metered publicBuilding : Bool) (heightDm : Nat) : Nat :=
  if metered then 0
  else
    let percent := (heightDm - 32) * 3
    if publicBuilding then min percent 100 else percent

theorem publicBuildingSurchargeCapped (heightDm : Nat) :
    heatingSurchargePercent false true heightDm ≤ 100 := by
  exact Nat.min_le_right _ _

example : heatingSurchargePercent false false 33 = 3 := by decide
example : heatingSurchargePercent false false 32 = 0 := by decide
example : heatingSurchargePercent true false 33 = 0 := by decide
example : heatingSurchargePercent false true 66 = 100 := by decide
example : heatingSurchargePercent false false 66 = 102 := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城市供热管理规定».Extra3
