import Std

/- 《绍兴会稽山古香榧群保护规定》
绍兴市人民代表大会常务委员会 · 索引公布日 2018-12-18，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴会稽山古香榧群保护规定»

/- 原文
第三条　市和柯桥区、诸暨市、嵊州市人民政府按照各自职责负责本辖区内古香榧群保护工作，并将其纳入国民经济和社会发展规划，保护所需经费列入本级年度财政预算。
市和柯桥区、诸暨市、嵊州市林业行政主管部门负责做好本辖区内古香榧群的保护、管理、研究和利用等具体工作，其他行政主管部门应当按照各自职责和本规定共同做好古香榧群的保护工作。
古香榧群所在地的乡（镇）人民政府应当落实专人做好本辖区内的古香榧群保护工作。
-/

/- 第三条第一款。市及列举的区、市人民政府按各自职责保护本辖区古香榧群，纳入发展规划并将经费列入本级年度财政预算 -/
def ProtectionPlanning (protectsUnderDuties inDevelopmentPlan inOwnAnnualBudget : Bool) : Prop :=
  protectsUnderDuties = true ∧ inDevelopmentPlan = true ∧ inOwnAnnualBudget = true

theorem planningWithoutBudgetIsInsufficient : ¬ ProtectionPlanning true true false := by
  unfold ProtectionPlanning
  decide

example : ProtectionPlanning true true true := by unfold ProtectionPlanning; decide
example : ¬ ProtectionPlanning true false true := by unfold ProtectionPlanning; decide

/- 原文
第十二条　古榧树的所有权人为养护人。所有权、经营权分离的，应当约定养护人；没有约定或者约定不明的，经营权人为养护人。
柯桥区、诸暨市、嵊州市人民政府在设立古榧树保护标志时，应当同时将养护责任书面告知古榧树所有权人以及其他养护人。
-/

/- 第十二条第一款。权利未分离时由所有权人养护；权利分离时按明确约定确定，未约定或约定不明时由经营权人养护 -/
def ancientTreeCaregiver (owner operator : Nat) (rightsSeparated : Bool)
    (clearAgreement : Option Nat) : Nat :=
  if rightsSeparated then clearAgreement.getD operator else owner

theorem operatorIsFallbackCaregiver (owner operator : Nat) :
    ancientTreeCaregiver owner operator true none = operator :=
  rfl

example : ancientTreeCaregiver 1 2 true (some 3) = 3 := rfl
example : ancientTreeCaregiver 1 2 false none = 1 := rfl
example : ancientTreeCaregiver 1 2 true none ≠ 1 := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴会稽山古香榧群保护规定»
