import Std

/- 《廊坊市养老机构管理条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2026-03-30，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市养老机构管理条例»

/- 原文
第五条　政府投资兴办的养老机构在满足特困人员集中供养需求的前提下，优先保障经济困难的孤寡、失能、高龄、独居、留守、计划生育特殊家庭等老年人的服务需求。
政府投资兴办的养老机构，可以采取委托管理、租赁经营等方式，交由社会力量运营管理。
-/

/- 第五条第一款服务优先保障。政府投资兴办的养老机构满足特困人员集中供养需求后，优先保障属于条文所列等情形的经济困难老年人 -/
def article5Priority (governmentInvested concentratedNeedsMet
    economicallyDisadvantaged olderPerson coveredCircumstance : Bool) : Prop :=
  governmentInvested = true ∧ concentratedNeedsMet = true ∧
    economicallyDisadvantaged = true ∧ olderPerson = true ∧ coveredCircumstance = true

theorem article5PriorityIff (invested needsMet hardship older covered : Bool) :
    article5Priority invested needsMet hardship older covered ↔
      invested = true ∧ needsMet = true ∧ hardship = true ∧ older = true ∧ covered = true :=
  Iff.rfl

example : article5Priority true true true true true := by
  unfold article5Priority
  decide

example : ¬ article5Priority true false true true true := by
  unfold article5Priority
  decide

/- 原文
第四十五条　国家对农村五保供养服务机构的管理有特别规定的，依照其规定办理。
-/

/- 第四十五条特别规定的适用。农村五保供养服务机构的管理存在适用的国家特别规定时，依照该规定办理 -/
def article45ApplySpecialRule (ruralFiveGuaranteesInstitution managementMatter
    applicableNationalSpecialRule : Bool) : Prop :=
  ruralFiveGuaranteesInstitution = true ∧ managementMatter = true ∧
    applicableNationalSpecialRule = true

theorem article45SpecialRuleIff (institution management specialRule : Bool) :
    article45ApplySpecialRule institution management specialRule ↔
      institution = true ∧ management = true ∧ specialRule = true :=
  Iff.rfl

example : article45ApplySpecialRule true true true := by
  unfold article45ApplySpecialRule
  decide

example : ¬ article45ApplySpecialRule true true false := by
  unfold article45ApplySpecialRule
  decide

end LocalLaw.«河北省».«廊坊市».«廊坊市养老机构管理条例»
