import Std

/-!
《合肥市全民健身场地设施条例》 · 2024年8月28日通过，2024年9月29日安徽省人大常委会批准，2024年10月15日公布
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14

第13条　公共全民健身场地设施重建、改建应依国家规定办理报批手续，配置标准、建筑面积等不得降低。

模型适用于公共全民健身场地设施的重建、改建。报批手续和配置标准由外部核定，
建筑面积以同一单位输入。模型覆盖条文列明的报批、配置标准和建筑面积。
-/

namespace LocalLaw.«安徽省».«合肥市».«全民健身场地设施»

/- 原文 · 第十三条（全文）
第十三条　公共全民健身场地设施的重建、改建应当按照国家的规定办理报批手续，其配置标准、建筑面积等不得降低。
-/
def meetsNamedRequirements (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) : Prop :=
  approvalProper = true ∧ configurationMaintained = true ∧ beforeArea ≤ afterArea

theorem area_decrease_precludes_compliance (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) (h : afterArea < beforeArea) :
    ¬ meetsNamedRequirements beforeArea afterArea approvalProper configurationMaintained := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2 h

example : meetsNamedRequirements 100 100 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 99 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 false true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 true false := by unfold meetsNamedRequirements; decide

end LocalLaw.«安徽省».«合肥市».«全民健身场地设施»
