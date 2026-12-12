import Std

/- 《江苏省机动车维修管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
-/

namespace LocalLaw.«江苏省».«本级».«江苏省机动车维修管理条例»

/- 原文
第十四条　机动车维修费用由材料费、工时费、加工费、维修诊断费和检测费等组成，结算时应当分项计算。
机动车维修经营者收取维修费用，不得超过公示的收费项目和收费标准，不得虚报维修项目、维修工时、诊断、加工、检测费用以及材料费用。
-/

/- 维修结算。分项计算，且收费项目和金额受公示约束，禁止虚报 -/
def settlementAllowed (itemized listed accurate : Bool) (charge posted : Nat) : Prop :=
  itemized = true ∧ listed = true ∧ charge ≤ posted ∧ accurate = true

theorem unlistedChargeFails (itemized accurate : Bool) (charge posted : Nat) :
    ¬ settlementAllowed itemized false accurate charge posted := by
  intro h
  cases h.2.1

example : settlementAllowed true true true 80 100 := by unfold settlementAllowed; decide
example : ¬ settlementAllowed true true true 101 100 := by unfold settlementAllowed; decide

/- 原文
第二十八条　交通运输主管部门实施机动车维修管理所需经费应当列入预算，由同级财政予以安排。
-/

/- 维修管理经费。经费列入预算并由同级财政安排 -/
def managementFundingComplies (budgeted : Bool) (agencyLevel financeLevel : Nat) : Prop :=
  budgeted = true ∧ agencyLevel = financeLevel

theorem fundingRequiresBudgetEntry {budgeted : Bool} {agencyLevel financeLevel : Nat}
    (h : managementFundingComplies budgeted agencyLevel financeLevel) : budgeted = true :=
  h.1

example : managementFundingComplies true 2 2 := by unfold managementFundingComplies; decide
example : ¬ managementFundingComplies true 2 1 := by unfold managementFundingComplies; decide

end LocalLaw.«江苏省».«本级».«江苏省机动车维修管理条例»
