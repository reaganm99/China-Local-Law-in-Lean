import Std

/- 《吉安市水库水质保护条例》
吉安市人民代表大会常务委员会 · 索引公布日 2020-12-22，施行日 2020-12-22
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
-/

namespace LocalLaw.«江西省».«吉安市».«吉安市水库水质保护条例»

/- 原文
第十三条　水库水质保护区的具体范围应当结合水库面积、功能、地形地貌、生态环境、汇水状况等情况，一般按照下列标准划定：
（一）水域范围：库区内校核洪水位以下对应的水域；
（二）陆域范围：大中型水库以库区内校核洪水位以上500米范围内的陆域（不超过库区流域分水岭）；小型水库以库区内校核洪水位以上200米范围内的陆域（不超过库区流域分水岭）。
-/

/- 一般划定标准中的陆域范围。大中型水库的陆域距离上限为五百米，小型水库为二百米，两者均不得超过流域分水岭 -/
def inOrdinaryLandBoundary (largeOrMedium : Bool) (metresAboveFloodLevel : Nat)
    (withinWatershedDivide : Bool) : Bool :=
  decide (metresAboveFloodLevel ≤ (if largeOrMedium then 500 else 200)) &&
    withinWatershedDivide

theorem smallReservoirOverLimit (metresAboveFloodLevel : Nat)
    (h : 200 < metresAboveFloodLevel) (withinWatershedDivide : Bool) :
    inOrdinaryLandBoundary false metresAboveFloodLevel withinWatershedDivide = false := by
  have tooFar : ¬ metresAboveFloodLevel ≤ 200 := Nat.not_le_of_gt h
  simp [inOrdinaryLandBoundary, tooFar]

example : inOrdinaryLandBoundary false 200 true = true := by decide
example : inOrdinaryLandBoundary true 500 false = false := by decide
example : inOrdinaryLandBoundary true 501 true = false := by decide

/- 原文
第三十五条　乡镇人民政府、街道办事处、水库管理单位、所有权人或者使用权人应当加强对水库水域的日常巡查，对危害水库水质的行为进行劝阻和制止，劝阻和制止无效的，应当及时向有关主管部门报告，并协助有关主管部门依法处理。
-/

/- 巡查主体对危害水质行为的报告义务。乡镇政府、街道办事处、水库管理单位、所有权人或使用权人劝阻和制止危害水质行为无效时，应及时向主管部门报告 -/
inductive PatrolRole where
  | townshipGovernment | subdistrictOffice | reservoirManager | owner | user | other
  deriving DecidableEq

def mustReportWaterHarm (role : PatrolRole) (harmsWater interventionEffective : Bool) : Bool :=
  decide (role ≠ .other) && harmsWater && !interventionEffective

theorem ineffectiveInterventionRequiresReport (role : PatrolRole)
    (h : role ≠ .other) :
    mustReportWaterHarm role true false = true := by
  simp [mustReportWaterHarm, h]

example : mustReportWaterHarm .owner true false = true := by decide
example : mustReportWaterHarm .owner true true = false := by decide
example : mustReportWaterHarm .other true false = false := by decide

end LocalLaw.«江西省».«吉安市».«吉安市水库水质保护条例»


/- 《吉安市水库水质保护条例》
吉安市人民代表大会常务委员会 · 索引公布日 2020-12-22，施行日 2020-12-22
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
-/

namespace LocalLaw.«江西省».«吉安市».«吉安市水库水质保护条例».Extra3

/- 原文
第三条　水库水质保护实行政府主导、社会参与、属地管理、分级负责、保护优先、综合治理的原则。
-/

/- 水库水质保护原则。水库水质保护同时实行所列六项原则。 -/
structure ReservoirProtectionPlan where
  governmentLed : Bool
  publicParticipation : Bool
  territorialManagement : Bool
  tieredResponsibility : Bool
  protectionFirst : Bool
  integratedGovernance : Bool

def followsReservoirPrinciples (p : ReservoirProtectionPlan) : Prop :=
  ((((p.governmentLed = true ∧ p.publicParticipation = true) ∧
    p.territorialManagement = true) ∧ p.tieredResponsibility = true) ∧
    p.integratedGovernance = true) ∧ p.protectionFirst = true

theorem reservoirPrinciplesPrioritizeProtection (p : ReservoirProtectionPlan)
    (h : followsReservoirPrinciples p) : p.protectionFirst = true := h.2

example : followsReservoirPrinciples ⟨true, true, true, true, true, true⟩ := by
  unfold followsReservoirPrinciples
  decide
example : ¬ followsReservoirPrinciples ⟨true, true, true, true, false, true⟩ := by
  unfold followsReservoirPrinciples
  decide

end LocalLaw.«江西省».«吉安市».«吉安市水库水质保护条例».Extra3
